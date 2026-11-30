Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001747;
	b=FIuSWk31BYo4icpbuqYOyVISHUzJm29ffs22h2eYru9ZRh3kYE419xb0gLhkgCNvGYih
	 SQdam3+5+c8wiYmrWfIBKWG2jtNKOS1g3UAkfkkRYPytgTs3xYJy2gXyntnlhlfI52+c6
	 /gyAj6Pr6uduxi9oCqKQHTrYcvMYfvF2mEIZDUGMThLmrX5+x+gbJyhsRtgpPDDAOi+VJ
	 Ui0CsGib6tC74p4Lvz5M5UcABE+swYG9T9GKtTOYJuq9QV9XCIvU4a4YPkYqGuKP3TR1X
	 LTvsfwrTtxKhb4olMDJimahPLg22MSe1EDoXLnE81mq9OgdzCg7ACfXsRMJVQBmeBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
	b=cX+2c1rI21bJQP65hl5LHSAv9xkN7E4T59ZBjCiUTgRjvGpsGa9ZJ4ImLban3AbMM6LA
	 wvZzTbjEN5l0JK/88OBQ7xMHQVH7sg9DbtykvJCR+9+i0EVmRJTdTWw3M+++HB+Iki/gU
	 Ay54w0gUPNN9vX0bkY/nVsRnXnOdLHg/D3+yZGIFA/dA/MshrBoCfIE0HqLsOUVLpZo2Q
	 lpGaXzNHbtcqdNKpxmmunuVgyIs0dg8/GayTYHUtQwIx+WyYTk7LNvb5/aRASXf2aHqiG
	 svgDxMjxjUatj01X5ys4cmjfRP3XL1RvyOK8PR+oC1HeaQRE6ev+80WVYHJUTWvPrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SeroesUV;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C149606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C149606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SeroesUV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2e9ae391a05so66406155ad.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796001747; x=1796606547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
        b=SeroesUVqCrA23SW4Brd6BQHI2qtk7wHEn7YI1jhyso5zYpEGE8xALR1qrr6XfLkca
         X1ULs61ZT9hZUG3L+NNgH9O3GPxZvCrz7kQLeiwIuv9hD0zmyFm6EvHiMyacDD7UjXp9
         nudils7UOVOWCgRz8nqrulJff0a6jAyaioe5M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001747; x=1796606547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SN+OvbyoeT8Kw+1MqPcvg5pvFq/ygGLyHg5fuC7W48=;
        b=2jRqk3o5ro7HxloOQAoe7Q9rcegBd+sK9UlwVA9eLY+zPZkvWvQjJnIdC4Hp4skA3j
         g48r/YnvLfPw5670mUxcveTDvRZ/yYFNSIOgbrmFupUnDAmtC7BiTT/1kep9k0ZzuuTo
         Xh6+52g4njnRVF/a7Aoofw3i1T16mFJdMmAAlLGC7QhGTIQ9JjdM4uRnBm4UZ4Sahs5q
         Zhq2UMeKtO5F4rrpfT6PYwOt9pzJC9CQ1L1DUWmmYvqTzi1YrUDgFkpuwwn1Z/8ayApB
         MrqJu8m94tpx0uIYs8r5J0LMbYBME/j0vtKhikjmYliop+9HxihPOgatae+fKgIIHsG/
         LS3w==
X-Forwarded-Encrypted: i=1; AL+hErErN+2thm1jHIPWLSAYALG5nqsF39vGh7R8hI2W4pNMWJxhJWThJ1674qAqbadt8qeFI6B3NHc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HpNLgWtoUa1C+lIvVnHb7ayyA3BDLkMlK4yLoM/HzcHgH0WCN
	y4Ls/3gcM363nl6CnvYZKnGf3z4wK6KVc7SS5FCnJ/eaZJiKHBQp/8U7LVERwklmO44=
X-Gm-Gg: AZFdTZc3IK4GhnGvuiAduUBKef5dOvyMM34dmBATdWRLr4H+6B6ogXBIiz5GwOf3aT6
	d39J2Rc4a3GruyBk1d9U0uTIkCqytBzZV9C63gJQF8NOQOvJ8uqJHCN2wRm5TDPmfIfZB5FexkX
	VYmXCONBRmfr0q2prW6oP+KvPCYcsWdPdQOZVLduKiICkEdFUGt+tVpDV5X22yrIcHtjDVMm4CT
	/wyqYrOrAmo21um5CGqZleQRP/5nF3f/1uZQH5/EFvzXp2PXpUzngmNylTocJZvzTQpSaBph91S
	Vr+cQukQ6Eh5zQuKZUoIlypqw0TyyJlZxUb+JAlV5K8z10+nqK7/mAhH3gX73I1GUhEeWMKHFkX
	9oo+3qriO20ref0sU2+gXH4x9AqHVep00sOSbZ18qOjGOAaFIaM8OGYBMONZ5abSnb/AdwDUgri
	j8A/0mX22oWDdlnjBO9zbOVWFLKBF8zTFMaaL/0CPpD/nQwVsfmDSujpXPUVZbmS4Q4njoxADBT
	zG8tDs2PtFHHKqWgyhnWLnQN4ZAKeHfGrooXWWccSwdeZkRVD6Ht5Mfz9sAXLq7jWepDpw6uFXG
	hKE+Qppw6iAofJbulT81Q3+UcMyJtcjkecX6ccq9/CF1t91nxvBIzo7lJxH4WLlQ7ZSe1JGDq86
	F4hIDYygj/r7fTUmPjQZDo3jHiFxX2UPnPI+sX7ODEuVCm3a3918j8wtvWAofVlmP
X-Received: by 2002:a17:903:228b:b0:2e8:3a42:7edf with SMTP id d9443c01a7336-2f031e4847emr261947395ad.12.1796001746804;
        Sun, 29 Nov 2026 17:22:26 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm98858205ad.49.2026.11.29.17.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:22:26 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH net v2 3/3] net/nfc: nci: do not hand a NULL skb to the nfc core
Date: Mon, 30 Nov 2026 06:52:08 +0530
Message-Id: <20261130012208.1962491-4-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012208.1962491-1-piyus@iiitd.ac.in>
References: <20261130012208.1962491-1-piyus@iiitd.ac.in>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nci_add_rx_data_frag() frees the skb and clears the local pointer when it
cannot make room for the data accumulated so far, then falls through to the
exit path shared with the success case:

		if (skb_cow_head(skb, reassembly_len)) {
			pr_err("error adding room for accumulated rx data\n");

			kfree_skb(skb);
			skb = NULL;
			...
			err = -ENOMEM;
			goto exit;
		}
	...
exit:
	if (ndev->nfc_dev->rf_mode == NFC_RF_TARGET) {
		/* Data received in Target mode, forward to nfc core */
		err = nfc_tm_data_received(ndev->nfc_dev, skb);

In target mode that NULL reaches nfc_llcp_data_received(), whose own NULL
test is on the LLCP local and not on the skb, and __nfc_llcp_recv() then
dereferences it in pskb_may_pull():

  BUG: KASAN: null-ptr-deref in nfc_llcp_data_received
  Read of size 4 at addr 0000000000000070 by task kworker/u8:0/13
   skb_headlen
   pskb_may_pull_reason
   pskb_may_pull
   __nfc_llcp_recv
   nfc_llcp_data_received
   nfc_tm_data_received

Test the skb before forwarding it.  The other branch,
nci_data_exchange_complete(), already accepts a NULL skb and reports the
error to the pending data exchange, so only the target-mode call needs it -
and returning early instead would leave that exchange uncompleted.

A peer reaches the failing branch by growing the reassembly with PBF_CONT
fragments until the GFP_ATOMIC head expansion for the accumulated length
cannot be satisfied.

How this was found: by AI-driven fuzzing built on top of syzkaller.  Its
analysis was then checked by hand against the code, the fault was
reproduced on net.git main under KASAN, and the patched kernel is clean on
the same reproducer with ordinary NFC LLCP traffic unaffected.

Fixes: 122c195872e9 ("NFC: NCI: Forward data received in Target mode to nfc core")
Link: https://lore.kernel.org/netdev/20261123023446.3350387-1-piyus@iiitd.ac.in/
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
 net/nfc/nci/data.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
index 4253edea5c8d..d7597fbd2a64 100644
--- a/net/nfc/nci/data.c
+++ b/net/nfc/nci/data.c
@@ -258,10 +258,17 @@ static void nci_add_rx_data_frag(struct nci_dev *ndev,
 
 exit:
 	if (ndev->nfc_dev->rf_mode == NFC_RF_TARGET) {
-		/* Data received in Target mode, forward to nfc core */
-		err = nfc_tm_data_received(ndev->nfc_dev, skb);
-		if (err)
-			pr_err("unable to handle received data\n");
+		/*
+		 * Data received in Target mode, forward to nfc core.  skb is
+		 * NULL when the reassembly above could not make room for the
+		 * accumulated data; there is nothing left to forward and the
+		 * core would dereference it.
+		 */
+		if (skb) {
+			err = nfc_tm_data_received(ndev->nfc_dev, skb);
+			if (err)
+				pr_err("unable to handle received data\n");
+		}
 	} else {
 		nci_data_exchange_complete(ndev, skb, conn_id, err);
 	}
-- 
2.34.1

