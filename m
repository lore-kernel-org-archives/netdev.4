Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933488;
	b=QfTz0usLrLbQLxbTp/oUlxezisn97/3Gl47myOQ8pn3R3fOcsM3Bc+fv8oh4DCenm3Lz
	 lyz87kcFz3ekiKybMeqg/57Hs5vQa9WerpG+jsvTbcrqYDA+zM20361zZD+eTlXBAhrxS
	 Yfa7t+YA3fl/kEwiLBWQiHcyQft00K5uLG+i0UCQ4hMWphyBTZDJKvxLSvvEbiFRcb6xz
	 NYa/lly8w1X0+MCGX4vBsVY5UVRLUXY7+Pbs7/48gwUuxeLguVjz32AFvwXV03DPktmeX
	 E1zHJE24Y0wopQHoAb/lxA4fpTAqnSpWiejXNEbk8cDRpb36FvvesLEHProA56N3Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=nUsY/+EAMoxk6eNuDuhrtuL3vSHhYxsQLE1RK0qQQJc=;
	b=SO6b24ilzG2UPufoeWS0dxZgIV90PFoNrkVVlqYXYhhoa++UmsCezFJ+jL1KK7+8S4C5
	 Ntz/m85XKPxLWtJOMjOYkfFbodZBLQk9tsc2M6ascoxvR6YgmJmPDuoOO2cpK7DPhuiOS
	 got3daOBevcRBXB75f4dfihChIg+PIR7nsvAjZp0NmnhSk6SwJ12eAtMi9Vtm9T9KMv7B
	 nnWYuIqnyjjIITM3fRMjnE938fPrrIlG60zNFyewLt3BH19UKOZybq+kU1aT3rjnX0PtT
	 nfcVR1XpE5k9xEFD1xp6HrTuS5BgP3d3snT2RrnFn2SG6ytymgl54U72yhN4QgsPmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="UXxxq/JC";
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48382606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48382606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UXxxq/JC
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LARPgMSPfFdABZSbQ3fin7PNt2+IDgJLr/DUK+3x3tw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797933480; v=1; x=1798538280;
 b=UXxxq/JC1lL9YqyTqAKW4V6BXpCtvVHG6WFQKd2CkNLcyS506Cbpa5+xoz7rgQ2iH2UHxnAI
 /+uJ4wpKq/+LsNwnYyx4XoIEeC5+5rF5BWojB37Cp0t3OJxDCSrzfabCVx949xYbCnbUqptbc4k
 3neeoUT6e/oF5rNY4RU8YF0Q=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a6ceb1a8ae1c4d1c;
	Tue, 22 Dec 2026 09:58:00 +0000
X-Mizu-Trace-ID: a6ceb1a8ae1c4d1c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 22 Dec 2026 04:57:47 -0500
Subject: [PATCH bpf-next v2] bpf: Use synchronize_net() for XDP dispatcher
 updates
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-feat-xdp-dispatcher-sync-net-v2-1-65f2d86e5874@linux.dev>
X-B4-Tracking: v=1; b=H4sIAJtJKmsC/42NQQqDMBBFryKz7hST0kS76j2Ki2gmdaBESdIQE
 e/e4Am6fLzP+ztECkwRHs0OgTJHXnwFeWlgmo1/E7KtDLKVSkgp0JFJWOyKluNq0jRTwLj5CT0
 l1Ep24tbqXncaamIN5Lic+ReMq6ujkmCoZuaYlrCdv1mc/r+LLFAgtaMRUt2V6t3zw/5brpYyD
 Mdx/ABHET8Q0gAAAA==
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, 
 Nikolay Aleksandrov <razor@blackwall.org>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Attaching or detaching an XDP program updates the XDP dispatcher, and
bpf_dispatcher_update() then waits for a grace period so that callers
leave the old half of the image before the next update rewrites it.
dev_xdp_install() reaches it with RTNL held.

That wait is a normal synchronize_rcu(), so every XDP attach and detach
holds RTNL for a full grace period, and so does device removal for each
device and mode with a program attached. This was found by timing XDP
link creation and close on a guest and tracing synchronize_rcu() with a
kprobe, which fires once per attach and detach from
bpf_dispatcher_change_prog().

Use synchronize_net(), which expedites the grace period when RTNL is
held, as tcx_entry_sync() and netkit_entry_sync() do. Readers run XDP
programs with bottom halves disabled, which an expedited grace period
waits for as well. BPF_PROG_TEST_RUN updates the dispatcher without
RTNL and keeps the normal grace period. Kernels built without
CONFIG_NET have no synchronize_net() and keep synchronize_rcu().

Creating and closing a BPF_XDP link 200 times on a 32-vCPU guest,
the first of two alternating runs per kernel gives (medians):

  operation               before (ms)  after (ms)  change
  attach, dummy, generic         8.01        0.26  -96.8%
  attach, veth, generic          8.01        0.24  -97.0%
  attach, veth, native           8.01        0.21  -97.4%
  detach, dummy, generic         3.99        0.26  -93.5%
  detach, veth, generic          3.99        0.24  -94.0%
  detach, veth, native           4.00        0.23  -94.3%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Keep synchronize_rcu() without CONFIG_NET, which has no
  synchronize_net() (Sashiko review)

v1: https://lore.kernel.org/r/20261221-feat-xdp-dispatcher-sync-net-v1-1-e0ba1265669f@linux.dev

Nikolay's multi-program XDP series [1] reworks XDP attachment and
leaves batching these dispatcher waits to a follow-up. This change does
not depend on it and can go in first; batching still applies on top.

[1] https://lore.kernel.org/r/20261217134102.1002987-1-razor@blackwall.org
---
 kernel/bpf/dispatcher.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/dispatcher.c b/kernel/bpf/dispatcher.c
index 79f0c222c5834..9c6a04f5c1366 100644
--- a/kernel/bpf/dispatcher.c
+++ b/kernel/bpf/dispatcher.c
@@ -4,6 +4,7 @@
 #include <linux/hash.h>
 #include <linux/bpf.h>
 #include <linux/filter.h>
+#include <linux/netdevice.h>
 #include <linux/static_call.h>
 
 /* The BPF dispatcher is a multiway branch code generator. The
@@ -128,7 +129,10 @@ static void bpf_dispatcher_update(struct bpf_dispatcher *d, int prev_num_progs)
 	/* Make sure all the callers executing the previous/old half of the
 	 * image leave it, so following update call can modify it safely.
 	 */
-	synchronize_rcu();
+	if (IS_ENABLED(CONFIG_NET))
+		synchronize_net();
+	else
+		synchronize_rcu();
 
 	if (new)
 		d->image_off = noff;

---
base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
change-id: 20261221-feat-xdp-dispatcher-sync-net-762813079787

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

