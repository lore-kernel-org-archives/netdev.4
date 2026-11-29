Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795922234;
	b=mOAqQhR0j06ROm+fbjG2M7TUQpQaJC0aq1tyNGn8XCLNEZi5n2CcGXLPgiUdWj0sm8os
	 b9eP6+49Scs2r9kU9QtdInCVp5Wg/rbuT/oc4H1t2SpuHtF9Ouj5Pt3iVIdJFB0eitTD6
	 WxKiXnZaRIKqFld1skqKeStxZ5JOMbP9cX4g4xwG4PYc8rwn3XKRNPyQEziByRioU2hEa
	 8766J0vRZCD/ThO7q4ZWQbrEdUcQcA7HNwg5RZsIpbxOEzdq2vREF13ANXrKK+gENZmfU
	 DaHmL/7JGKbhVUYsZUxTZg/zc/bo+yjQg6TZOzB0R+GKLx3yo78vU9RCu9Pdc3weH0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vR425eZ0cITScqwBXeRMs9AYRVA3i4VzFwX1oUmweIg=;
	b=xJ3171GCk/HA44q6fY4+zSUXyuuV3IemrtZu7hYYup52DVEbEugvn29sCndNKowKB7bA
	 TMaBt+GSzPS6pc6tDIFrS69fCKjWX7I/Lw8SKF7VgcEJX4UvhTz9mkCL1M7pDltasm8LD
	 NQdhhki0n84wyCTWPs/wznzee1315sK7xxs1esaTYMjkeUyNOcz9ZI5QxzbPQdUr0AvW2
	 2hhZ13EMrCJq8nFQmazm0QRR6AE8XKtvHcedRBopwAynOFzqM5vGrtrEPc2zHtHmHz3fB
	 dBGFOlM9h7MuKBwxBJBHAoaPGTtnN1VJH+VAC4guOK1/Z6kl+JRand7V2tpUMAvCvBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTsQrnd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD702606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTsQrnd3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795922234;
	b=OFGeznm86xIQjsawkWI1WFIXzgG03+mg1p2piyc/Z5WvMcOS8zAP6TCU1Yce+n11oHmp
	 PLDT7dYPPgvE9jl5JHIYJ79kRtaC0wFTrtTd9q/29r9Zu7lkweRRf5Jb+0uQbH28hW+CB
	 oaAd0PBtW5QsrRS8VQkVFiEVqi8TiZ8UkqQ3sGoZU31dVctxKV3ZG5R5HV+BZvVon51eH
	 g9tYDxY7zNZOb0LCe53wU/piQ2Wwm+jpzBdYy67dFgaMiYDMh6iOoxWTs8DeZYHhZiV0R
	 Qk1Gw1KqPgfI5TgosrJ0PsZMJ2jSOemYmrdyM4reY1ygdDbFuu7boq9UTJwdYbrsP/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795922234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vR425eZ0cITScqwBXeRMs9AYRVA3i4VzFwX1oUmweIg=;
	b=mTrdZfjyUfJH3ccqy5cPC6kMNH4KmRmf0E9sMY+FufiDjt7a49xIEo0hQu1O+0cbgEfi
	 tvXtqFeiNohwmFTuQYQVNjFe1emhpXQHxmsNyz8jCZtOUtMMiawZ4Wn0yTPED72trgSXQ
	 dRA2cwFYR36m8QaolZ+j619Wv2KMng9V5GbSiVhfCxaFByWBIwG0r9d4xQxwSJV5I77Mq
	 SvBlWFlTbRkFhUrP9SO2qqUEx+nv6HR1IZASxb2CH5DeRGH9pd3fFNiQfZJzTetku4RvB
	 qkrKS3b16Zvp1hsygPz7fwzFq835+83nnhjUgmlQeq+KcCPb6XDoF8FOZZ0L9mGmAdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 253511F000C1;
	Sun, 29 Nov 2026 03:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922234;
	bh=vR425eZ0cITScqwBXeRMs9AYRVA3i4VzFwX1oUmweIg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iTsQrnd37OSrufPwtVJSV4lKHHHJtZLHVlwfV0iY1XK+W46cUf5gR/Hh360mebX3G
	 9H6qGhir0Jt9TKTxQZ9qXG4VUw4FnoElimaIigOwEunCF6RfPVYEAKxUm4+Y2ws+LP
	 BMqjPnkr2MWOXyDmpuVh/D2y/WM9iVdgguMhFGDN2IJZyjO3t5zbBBJ0KSdNupCGYn
	 llTXJEqqZiDCf3Vx0fhQ0zsS8XuFeQ+oUF7PuQBddwMPBBoqVYGi1w461ywgl6B8H1
	 0coAM8kJ3BKJkITaGbVLUA88pcZEi3+/2lWgt6NqGpMYxfx8GivCNhfJNVaielbQBu
	 G08srcSZBkNRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F9544E30D;
	Sun, 29 Nov 2026 03:17:13 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sat, 28 Nov 2026 21:17:06 -0600
Subject: [PATCH net] cxgb4: reject zero-length write to the MPS trace
 debugfs files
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
Message-Id: <20261128-kbug-l007-v1-1-1ec16a441e68@illinois.edu>
X-B4-Tracking: v=1; b=H4sIADGZC2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyML3eyk0nTdHAMDc92kJDNTS0uLREtLQwMloPqCotS0zAqwWdFKeak
 lSrEQweLSpKzU5BKQKUq1tQD3C6D1cgAAAA==
X-Change-ID: 20261128-kbug-l007-bb65998a9910
To: Potnuri Bharat Teja <bharat@chelsio.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hariprasad Shenai <hariprasad@chelsio.com>, netdev@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795922233; l=2547;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=2kFuxM/xe28mh7B9s1uO1GCOmx5XKDm0gsHeMkhZFe0=;
 b=9n2eA1Rop3LiRbpjXhV+/2PJBgcbxs9+L8NIlPtJjJuTmiF7sdqHWCCTIV8dOcw5SWeS/dMP0
 tblUGIOtyyfCR+sKI9sE3zcKBIK+kOQuJLptpt+E9yL6kYlkeDbOAcn
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mps_trc_write(), the write handler of the trace0..trace3 debugfs files,
only rejects writes longer than 1024 bytes. For a zero-length write it
allocates count + 1 = 1 byte, copies nothing and then strips a trailing
newline with:

	if (s[count - 1] == '\n')
		s[count - 1] = '\0';

With count == 0 this reads s[-1], one byte before the allocation, and
writes a NUL there if that byte happens to be a newline. vfs_write() and
the debugfs proxy pass a zero count through to the handler.

Return -EINVAL for a zero-length write, as mbox_write() in the same file
already does. An empty string is not a valid trace filter anyway: with
no port given the parser ends at the inval label and returns -EINVAL.

The files are mode 0600, so only root can trigger this.

Found by code inspection with an AI-assisted source scanner.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: 8e3d04fd7d70 ("cxgb4: Add MPS tracing support")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Design choice: reject count == 0 with -EINVAL instead of guarding the
newline strip with "count &&". mbox_write() in the same file already
does this, and an empty filter string fails with -EINVAL later anyway
(tp.port stays TRC_PORT_NONE). The one visible difference is that an
empty write no longer writes MPS_TRC_CFG_A before failing.

The pending net-next "cxgb4: extend debugfs support for T7 adapters"
touches the top of mps_trc_write() but not these lines.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
index f521737d1275..7ffe818ee000 100644
--- a/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
+++ b/drivers/net/ethernet/chelsio/cxgb4/cxgb4_debugfs.c
@@ -1429,6 +1429,8 @@ static ssize_t mps_trc_write(struct file *file, const char __user *buf,
 	 */
 	if (count > 1024)
 		return -EFBIG;
+	if (!count)
+		return -EINVAL;
 	p = s = kzalloc(count + 1, GFP_USER);
 	if (!s)
 		return -ENOMEM;

---
base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
change-id: 20261128-kbug-l007-bb65998a9910

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


