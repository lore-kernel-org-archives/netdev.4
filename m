Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797917460;
	b=37oZPKR8S4U0mZRrUyVg1m5rB0Ix7YkX3Y/Comph1vpB6MbJHNX0HD1q/sy0ylRhuBXe
	 i2dkyMMtUiUbM3fqSsDZr0uy3zZeRNbj6ihmZUMpE+o7d5e3hoFdP+8RJsG5n88IcushJ
	 MtqIbohEd2SR4IxgjG5+ao9clDzxArL8i3B4Dos9wKmL/PfnXMwzLT8NaY92bGHq/6Tzd
	 dufZB053GEWhtmWswiN6bqDZA/MWe1EBkXq3FUwwMaWnZQFz5aDLsSW4hD7h6WhegjH/n
	 xn3fQ+gzPW3hIHfht9orhb/BidmWoX+UbKFvutArCbrbdzOgPpAH01rK5c632+/TVBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
	b=Lb3XZxeg/c7+en+HxSiDec2vtC9yHEqv7UESsYK6WxOv4wf0R2HSaJ1AkEcY4MSaRXZP
	 pvN+YEZQR+s9Z6WhJ79qosvEnY4X1kpYpZD7o/6cMlx2wMhtkmF0AR/yy2N/mHsLRUPRb
	 CR42tC9y40zVPCtPwFHF7JgYOEDYBiwW1BurvxeJ5DqaLxazE1K3aNflnnkVMbPk3rQeD
	 oTNfhQG4XC0pVSjt/GDEGLWVO7LSpD7iZy4AUMdlvhDfvQwd6ufLrmOyrD1BbuthtKIAo
	 jMSFlHI6k7Gc0eOtIKhUzDrR8uFLOmKwjXjR+Ls11nmKEu61W/UiZqnuYvvDFjwn4ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=DH8pmHCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB078606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB078606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=DH8pmHCV
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1c00498b961so721378c88.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 21:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797917458; cv=none;
        d=google.com; s=arc-20260327;
        b=cmEd0MFcX47EFWEqcqepNj3YtOJzYFYjbJUtPm7PaiZyAWZnEKSJfKfInMifSQIraJ
         UUGeoN3Yjvme0MOG6RCTq+E06qbQ7EH//6M/XGSHsS3tFoOzGHZyuUhiQFwMgGLtkIVq
         KHGudPLsNtgSUrmjzN78v6u5/vsNG/F5gJzEh7DyaLELToySNIfqVIs1dX/JCFkZChqA
         psQK4FXVIhXb5vNjEjmLwjKczi0r6Oybz9tK4HveEKINc7KHU3/rtYuKTZDhlwIFgQTA
         OzBjheAoGilQWnFeOM3r+boEHpfUBR8q0PvFEO9Cb2Bv/l0f0Lz2UsYC52GaCmuHHrJK
         5svg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        fh=kjb2CMERhgbDe/3s3IV0OnjGCx18ljQ+K93tDFZiSP8=;
        b=F9FS8SoybrlUfIkbf9hSiofJkaZLFji8kDl9QPJX0cHTjHpvLA9bbRbaF6eHscqaDZ
         d26JucwAgfzoR+4EfyBhmVvJTauHLGQHDgSSUxILX6TKLpEVEI3ojCIG43rFdL1NOM8o
         trmj8VkjMBSPUe8LCbFNO1OIvzyFcSbe90tVYrRq+DMTPNW3SGUtFdfwLE5HwApIL4mP
         ATsDVxzg/KrfztHxn4AUQjkYFxyLmF7xhfDNihCqHmYkm3rvTVpB5o8RjpV6CKkCdQcC
         IXG5mO8b5mvuTa8qdD/ZwPERGL6d9fbEWWG2zsyXTUn2edlOB+duTQdQuznnjnIwBNCi
         iwpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797917458; x=1798522258; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        b=DH8pmHCVNRnKnCGSRRBNZSHnrGOoSI399H+BHylDs2n3Bn/NLS9J1SX39x0EezOMop
         JAYViKpwMIn7WhRDoHTXtYjHP4M1mup3ol5uwI7uydRmTX2WWp05uU8hBIniqPMoVhyM
         2IEBq0wGbzv0n3UMTxFbhQjZPajpW5stmJHpk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797917458; x=1798522258;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TMSES7noJGN27rttUyPYDF6gNDLH7Eq6EHwpWI1RlnU=;
        b=PAbUgji9iy7cO+kJBDzf/II5S5VxYxfatfYrTJmzIp4UHiHEQEmoZtQwPBSj8Abq5t
         2ERwZMSFVPEk60fWMwwVRp28f1EwjqDOs1WWbOECyD5ecrHDIzYfKZk62J+ZCFU0l13x
         87jwGivgblMVXCTijy5OLyAz1nClKv8uBBVZRoOJYt4zvClux1kBDf/aMwN8lACvaO/9
         6jWid1Nielbz8qnc4Lk+fvZVHYHYLBSpzt2x0WCMZcSd5S6QiHjErf3V0OuMDVgR1mJ1
         UXby0ekKNQLbXKut3LupIdnXM4DuyzY+/q6BRHG2JJ9jmmbNZ15B/6d5putJ1EPVNXi5
         BjDw==
X-Gm-Message-State: AB4q+uFW7pYgGbAbear/d4cQx7CnoeiUkMBHOQsf8WsuJbh2xConDeUD
	CqhYusVprAW4OnZlsn0O2RdBfvLARnpQR92sUm8BSe8Z2AlLd/DLBDYN0rJ6Tkz7iCV8yxGoDRh
	YVtoiuKOmnPUTlg88EJ04xEAsikBXf09fVVmBfYKOlw==
X-Gm-Gg: AZFdTZcNLvD3q70rk4FZDSCSFu3EBPt8BC6ON++N1W+O9fd9RLP91yaFktA8sxkw7MU
	EvdN6nVSrxGO/eoWtdOZS51Pq8qcQ0sW1ZXLe3WaksQk9qELkfTgHvrWTjrdCw8g9fjeZ+mufpZ
	KtyQMnyqNajRAQLVnr5qgQ3ZhH8w3VEmI4UqwgsTVyQLAEDlmJdV0yIkmhReAX+BCqj5CycQJnL
	EXUPrdYDuVG8B6q1W7vZNXFppycArZ/iSvM9YrNGwq9a20wfgZ7QMfYYOVDivfaG/wD2afF1Nq7
	W/xnThEVZ9f/wdAOeHBoRYFkHYiVtv4jEweeif3NJBtwZxe4DhyfIkt5pwHlaFewisTxBaPqGjK
	OEcPAEtt6tlPbRkrgSk5nBLiIgOgfdqm1PzJQ3Q7I7eh8Iw8p5p8tm6AsSjGvSNP/n2gXvK0TBn
	kxxywHy3/ee3QSDm5F
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id
 a92af1059eb24-1c9b7db2b97mr955362c88.17.1797917458473; Mon, 21 Dec 2026
 21:30:58 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221153550.50992-1-olivier.2.smet@gmail.com>
In-Reply-To: <20261221153550.50992-1-olivier.2.smet@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Tue, 22 Dec 2026 14:30:47 +0900
X-Gm-Features: Aa3M54rVhyQVuMahpyzrozA7sBnYfQEfBm4a8JP95IeQctb_QRXIi40dZdo5gAA
Message-ID: <CAFr9PXkOpYNFOk9r88QNK4ZQcdTReBqgTDcFKy_erEmX5O1J=g@mail.gmail.com>
Subject: Re: [PATCH net] net: 7990: do not wake the TX queue while the ring is full
To: Olivier De Smet <olivier.2.smet@gmail.com>
Cc: netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Olivier,

On Tue, 22 Dec 2026 at 00:39, Olivier De Smet <olivier.2.smet@gmail.com> wrote:
> Not tested on real hardware.

I let claude test your patch on a real MVME147 for a few hours. It
says the bug is real (it reproduced it) and that your patch works.
Doing that it found a second race and spat out a patch to fix it:

<clanker>
The second race: lance_start_xmit() sets OWN on the descriptor and
only afterwards increments tx_new, with interrupts enabled in between.
If an interrupt lands in that gap, lance_tx() sees an empty ring,
retires nothing and clears TINT, and that frame's completion is lost.
The fix is to
take devlock before the hand-off instead of after it.
</clanker>

diff --git a/drivers/net/ethernet/amd/7990.c b/drivers/net/ethernet/amd/7990.c
index dc709e4189d5..710989075bd5 100644
--- a/drivers/net/ethernet/amd/7990.c
+++ b/drivers/net/ethernet/amd/7990.c
@@ -586,7 +586,11 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
struct net_device *dev)
                memset((void *)&ib->tx_buf[entry][0], 0, ETH_ZLEN);
        skb_copy_from_linear_data(skb, (void *)&ib->tx_buf[entry][0], skblen);

-       /* Now, give the packet to the lance */
+       /*
+        * Give the packet to the lance and account for it in one go: an
+        * interrupt in between would retire nothing and clear TINT.
+        */
+       spin_lock_irqsave(&lp->devlock, flags);
        ib->btx_ring[entry].tmd1_bits = (LE_T1_POK|LE_T1_OWN);
        lp->tx_new = (lp->tx_new + 1) & lp->tx_ring_mod_mask;

@@ -595,7 +599,6 @@ netdev_tx_t lance_start_xmit(struct sk_buff *skb,
struct net_device *dev)
        WRITERDP(lp, LE_C0_INEA | LE_C0_TDMD);
        dev_consume_skb_any(skb);

-       spin_lock_irqsave(&lp->devlock, flags);
        if (TX_BUFFS_AVAIL)
                netif_start_queue(dev);
        else


Cheers,

Daniel
