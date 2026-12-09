import { GITHUB_OWNER, GITHUB_REPO, GITHUB_REPO_URL } from "~/constants/app";

interface GitHubAssetApiItem {
  browser_download_url: string;
  content_type: string;
  download_count: number;
  name: string;
  size: number;
  updated_at: string;
}

interface GitHubReleaseApiItem {
  assets: GitHubAssetApiItem[];
  body: string;
  draft: boolean;
  html_url: string;
  name: string;
  prerelease: boolean;
  published_at: string;
  tag_name: string;
}

interface GitHubRepoApiItem {
  description: string | null;
  html_url: string;
  name: string;
  open_issues_count: number;
  owner: {
    login: string;
  };
  stargazers_count: number;
  visibility: string;
}

export interface RepoSummary {
  description: string | null;
  issues: number;
  name: string;
  owner: string;
  stars: number;
  url: string;
  visibility: string;
}

export interface ReleaseAssetSummary {
  contentType: string;
  downloadCount: number;
  name: string;
  size: number;
  updatedAt: string;
  url: string;
}

export interface ReleaseSummary {
  assets: ReleaseAssetSummary[];
  body: string;
  isPrerelease: boolean;
  name: string;
  publishedAt: string;
  tagName: string;
  url: string;
}

function getGitHubHeaders() {
  const headers = new Headers({
    Accept: "application/vnd.github+json",
    "User-Agent": `${GITHUB_REPO}-website`,
  });

  if (process.env.GITHUB_TOKEN) {
    headers.set("Authorization", `Bearer ${process.env.GITHUB_TOKEN}`);
  }

  return headers;
}

const REQUEST_TIMEOUT_MS = 4000;
const CACHE_TTL_MS = 10 * 60 * 1000;
const cache = new Map<string, { at: number; value: unknown }>();

async function fetchGitHubJson<T>(path: string): Promise<T> {
  const response = await fetch(`https://api.github.com${path}`, {
    headers: getGitHubHeaders(),
    signal: AbortSignal.timeout(REQUEST_TIMEOUT_MS),
  });

  if (!response.ok) {
    throw new Error(`GitHub API request failed: ${response.status} ${response.statusText}`);
  }

  return (await response.json()) as T;
}

/**
 * Cached GitHub read: fresh values are reused for CACHE_TTL_MS; on failure or
 * timeout the last good value (or the fallback) is served so pages never hang.
 */
async function cachedGitHubJson<T>(path: string, fallback: T): Promise<T> {
  const hit = cache.get(path);
  if (hit && Date.now() - hit.at < CACHE_TTL_MS) return hit.value as T;
  try {
    const value = await fetchGitHubJson<T>(path);
    cache.set(path, { at: Date.now(), value });
    return value;
  } catch (error) {
    console.warn(`[github] ${path} unavailable, serving ${hit ? "stale" : "fallback"} data:`, error);
    return hit ? (hit.value as T) : fallback;
  }
}

export async function getRepoSummary(): Promise<RepoSummary> {
  const repo = await cachedGitHubJson<GitHubRepoApiItem>(`/repos/${GITHUB_OWNER}/${GITHUB_REPO}`, {
    description: null,
    html_url: GITHUB_REPO_URL,
    name: GITHUB_REPO,
    open_issues_count: 0,
    owner: { login: GITHUB_OWNER },
    stargazers_count: 0,
    visibility: "public",
  });

  return {
    description: repo.description,
    issues: repo.open_issues_count,
    name: repo.name,
    owner: repo.owner.login,
    stars: repo.stargazers_count,
    url: repo.html_url || GITHUB_REPO_URL,
    visibility: repo.visibility,
  };
}

export async function getReleaseSummaries(limit = 6): Promise<ReleaseSummary[]> {
  const releases = await cachedGitHubJson<GitHubReleaseApiItem[]>(
    `/repos/${GITHUB_OWNER}/${GITHUB_REPO}/releases?per_page=${limit}`,
    [],
  );

  return releases
    .filter((release) => !release.draft)
    .map((release) => ({
      assets: release.assets.map((asset) => ({
        contentType: asset.content_type,
        downloadCount: asset.download_count,
        name: asset.name,
        size: asset.size,
        updatedAt: asset.updated_at,
        url: asset.browser_download_url,
      })),
      body: release.body ?? "",
      isPrerelease: release.prerelease,
      name: release.name,
      publishedAt: release.published_at,
      tagName: release.tag_name,
      url: release.html_url,
    }));
}
