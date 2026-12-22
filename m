Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916596;
	b=GaD1SSrsRrheWPxczxPhOnyAEC+U44p40PamNXCbmiuxoWukFAZYZNjTAQXW6DtU5kz8
	 yxeJxRJoS+sSqI4CQWzsxsD54MQS2u/JJMUuKGgofFJyLQ+qlJUR6ZsP1oDkG0W97aCzb
	 FDtcmlQRMZvoH8yZb+3GAqdFjo2fnDO/6bBq+IUjUoC8K7c8h5CZAxFnDCsKIf7fgzCNF
	 B5aRP9ZNJwrqPINSXFMyCRzIQBOok7JRpbSD7V1oS+ywA6zsHqI90+32JsstoNWln/nFr
	 TPCMoB3BPAh3+t91S74J2j9aXZ3Ev6SWH5WHUKOqGPeXjH3Bmbib+u9H0xaqkoVPlLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916596;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fENDiRLRcDzx6E2Z3TPJ5IBrbbKOxUVyGcDI26H6jWA=;
	b=RwyxX38dhmRCHOSkv+6ooRAPsTkD0SZ3//TF8NZHdsurlj1g6kK2WTqmUiN531/+df5a
	 d38vKAuDs9jsTtull9vRZBUWZqmMY4POxFK8GOlfr1Nkl7I35+WDNB5OnbHby9lQhJdy0
	 akEWmaSzvZuAFJLKfzrd/EGMsH7XVbMQ40Y+gjMRVA8R2DWf7rl/z81Y2LtDeimsYdOSn
	 5+4G7L/Zhbce+LYvqe634bTjj6A70Fq9Nb6wFXUrOMmZzNHFzhZtJUgfsdtUbQBrBJbLh
	 jUSKipMVx0UVUv+1VK36u4tFtaxQ6lX65KgqAiwW9RbVnEV/T8MmMkR/2VqiVkE2ncw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf3vNWOM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D836C606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf3vNWOM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797916596;
	b=NSy4o07eWB3IKySdGXmmNgpfDqSSlxQyiHBJW66BU/zOKHXKrfpCPRKmAXbr0NrKeSK9
	 XDuuToKG8pPwdGvOnQcwzPw2vex0Ydmu+OyAPj2bPS6xUgoT1fOWUAlgIGfkKm3hQxzdV
	 elzw09GEklBW25gO9JwFsSXr6G9w2HrtgN1SKWA0saGUGHOeIAZTtFMEgQ3VMG23fNtrG
	 WUoe9G+S86+80WSX21XUzTQ3tbCpWgnypHcl+ZIAjs1Y2lQDXMXe/HonM0/ydgsxUxQEB
	 WvUP7XvFOLRm7E6exhMeIIWSrboXYL3aEw54iLTMrY6b2TWI8GWXSovdhC5ZhcBt6mA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797916596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fENDiRLRcDzx6E2Z3TPJ5IBrbbKOxUVyGcDI26H6jWA=;
	b=GaunlK1Keh5nUJ09x1iWSgT47SXmmGRXYtECyCMXWgRNAabiG1/ZGURr7+PMlyk2mJ9+
	 vpscgaUXxEDQI/m6fOCuFLLLMuWYO533pKxwSYRjW4xIdHRcuEbLx/jpj7juzHzVPeBTA
	 ycy1vwlgBOv+pAW/tFDdwK6bl9s/89DPSAwGFL1UNt8HvEUadOlupGZJoNAkVzTA46Pol
	 eZqCFYpKDLJmarGyhFdiAn6eGzLrvgND+fIj6W4y6KkJ34QPJgcbpdqn+v+LTunVMcxno
	 ztjDuKrFj3ivkH33BJ2vU1RADFnAZ/KYLLrku+lU4TsjzUmlmC+Zg+OYZCCWAVUtruw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 281511F000DC;
	Tue, 22 Dec 2026 05:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916596;
	bh=fENDiRLRcDzx6E2Z3TPJ5IBrbbKOxUVyGcDI26H6jWA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nf3vNWOMQshwS+W2mEak0UrsQHVHnntZBQXLJTG5ml+xBm5du6IIh08BU3sdx+BPb
	 Ri6mf9y0f+GM43XxzMDGk7AWGRauDMcP+950PXD1FaIX0s/s8R2cdtGnYJkDQkYrMv
	 PlxT0T5oGvBZ4ZyfAenU9LxDyXQZbMsr9xvcy5/57V+LFE78LyDA90UMpgPQm6mY5q
	 pgBELdKg5rGujc9gazja+ljLd5eA2QeNbnLqKq5HvD+GlmmsKLl9hM7ScVdg+D+yfu
	 BGO8Q+5YqF6ZW3U+EwjoZuzE1YAUF/CbBF0HXj/8I+ktCsUAXBoawi1qXYASQRPYzX
	 aQAVwz/v6xL2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB91C56626;
	Tue, 22 Dec 2026 05:16:35 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+evangao.dev.foxmail.com@kernel.org>
Date: Tue, 22 Dec 2026 13:16:34 +0800
Subject: [PATCH net] psp: restore psd->generation when key_rotate() fails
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
Message-Id: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM0QrCMAxFf2Xk2aCNMpm/IntIa+oiWEczpzD27
 7bu8RzuPQuYZBWDS7NAlllNX6mA2zUQBk53Qb0VBjpQ64gI/Qk/PItjHG3ENp7jMUTqqHNQPmO
 WqN9/7wpJJug3aW//kDDVUp15NkGfOYWhqjLcP1nTVoZ1/QHlwde+lwAAAA==
X-Change-ID: 20261222-b4-wave1a-psp-6f7f3cf29291
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
 Daniel Zahka <daniel.zahka@gmail.com>
Cc: Bhargava Marreddy <bhargava.marreddy@broadcom.com>, 
 Kiran Kella <kiran.kella@broadcom.com>, 
 Akhilesh Samineni <akhilesh.samineni@broadcom.com>, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Wei Wang <weiwan@google.com>, 
 Simon Horman <horms@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797916595; l=1550;
 i=evangao.dev@foxmail.com; s=20261125; h=from:subject:message-id;
 bh=h5969o5alrMsD5Z5Ix+fZxQ6l5NI/cZMlAI7C1mqcIU=;
 b=qdfYCmqMK+GSSk6g1bVHEfVNzbJD7HT+II+sdGf6q5WhG/sRZOxSl85k5Rtojmj7NiIeLg1nj
 8WphI6er9wnAd52loQVI0fkL53MWzLbmpFdxDTDK/lxFADUkxqS5+sZ
X-Developer-Key: i=evangao.dev@foxmail.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for evangao.dev@foxmail.com/20261125 with
 auth_id=1956
X-Original-From: Yu Gao <evangao.dev@foxmail.com>
Reply-To: evangao.dev@foxmail.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <evangao.dev@foxmail.com>

psp_nl_key_rotate_doit() updates psd->generation to the next candidate
value before calling psd->ops->key_rotate(). If key_rotate() fails, it
returns without calling psp_assocs_key_rotated(), incrementing
psd->stats.rotations, or restoring prev_gen.

For drivers that track key generations and can fail rotation, leaving
the candidate generation in place causes subsequent Rx associations to
use a generation that was never rotated.

Restore psd->generation to prev_gen on key_rotate() failure. Verified
with netdevsim by temporarily returning -EIO from nsim_key_rotate() and
checking the generation returned by PSP_CMD_RX_ASSOC.

Fixes: e78851058b35 ("psp: track generations of device key")
Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
---
 net/psp/psp_nl.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/psp/psp_nl.c b/net/psp/psp_nl.c
index cdfc2d72f..1c9e2afb6 100644
--- a/net/psp/psp_nl.c
+++ b/net/psp/psp_nl.c
@@ -511,8 +511,10 @@ int psp_nl_key_rotate_doit(struct sk_buff *skb, struct genl_info *info)
 	psd->generation = (prev_gen + 1) & PSP_GEN_VALID_MASK;
 
 	err = psd->ops->key_rotate(psd, info->extack);
-	if (err)
+	if (err) {
+		psd->generation = prev_gen;
 		goto err_free_ntf;
+	}
 
 	WARN_ON_ONCE((psd->generation && psd->generation == prev_gen) ||
 		     psd->generation & ~PSP_GEN_VALID_MASK);

---
base-commit: 8092f60a2062c617212ef365fc78259a89286a02
change-id: 20261222-b4-wave1a-psp-6f7f3cf29291

Best regards,
--  
Yu Gao <evangao.dev@foxmail.com>


