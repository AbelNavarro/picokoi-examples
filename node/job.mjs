// Run a job and ping Picokoi (https://picokoi.com): success, or /fail on error.
// PICOKOI_PING_URL=https://ping.picokoi.com/<token> node job.mjs   (Node 18+)

async function ping(suffix = "") {
  const url = process.env.PICOKOI_PING_URL;
  if (!url) return;
  try {
    await fetch(url + suffix, { signal: AbortSignal.timeout(10_000) });
  } catch (err) {
    // never let monitoring break the job
    console.error(`picokoi ping failed: ${err.name}`);
  }
}

async function main() {
  console.log("replace with your job");
}

try {
  await main();
  await ping();
} catch (err) {
  await ping("/fail");
  throw err;
}
