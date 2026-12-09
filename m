Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785399;
	b=P7pxGhWj1ig6lMT9G93DHdDv2ZHYN9TAgusU4LyH8dGV2gN/gk8wGYD3MXf3rFsnzQ6g
	 KrOmWXX2/TvUjy/C+fSHYHutUvtdfRQssHjqjgHRHDnP/k8up26PepRtb7p5cGvo4zMgr
	 PgqkO7YhFQk9y+ZMQZ+exrV5tlfCMF8UGM0ilN1cmmtcDFFVB+966xXENROYeggB9i9gh
	 z9cIoSdYI//sUlcommBIu5yHeaihiSN7NZOyH8ypQ8V0DR2DevNDIO34TTGyCFMbs94Me
	 3opFG6XkhSzxoUnL5X/XS9PoxRmH97ve6M9jPb/CD+Cv3E5NHLIdY3EcZFsRtJQ6tfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pi6U9NjJgGBASIEYOcPP3oHrhKIxM+T3SE20EgJX6Dw=;
	b=iHupO+ta88HSU+3roEoqu5Jzbv7EPzluhVsRnwj4WRZuc7HvSyu4XPMPAbgbu20KPaij
	 V7zASm354JG49JFUI4l43HCGzJqDld3tIp+8MfyFMffAVSFTXeOWsKG0fGH5G8eBTwSoT
	 FAj2wzy08hvqYL4zLJzvC5T6ERtuiTk4l5+yFi2j1te0JqtyJttGrTqsIZUFSUhrLbSmW
	 Tf3LJIClrjVkZ/pH8hYHi//roO58JtKkpd4yjqXtf/hAVfMpuF5vgihVbVOg0Esu2yEKJ
	 5Xl15/V3NuwsuX6OtoH72rKI6XoyRNpjbKoYUb1z0uThd3IdfGoQsRr4QOQrJaCndvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IqnIgBzd;
	arc=none smtp.remote-ip=209.85.160.100
Received: from mail-oa1-f100.google.com (mail-oa1-f100.google.com [209.85.160.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79535606A68F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79535606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IqnIgBzd
Received: by mail-oa1-f100.google.com with SMTP id 586e51a60fabf-4f5baa543baso50632fac.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785397; x=1797390197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pi6U9NjJgGBASIEYOcPP3oHrhKIxM+T3SE20EgJX6Dw=;
        b=IqnIgBzdUSUTOkF/ivB8LbG1ZSrdClVD7nuFFxgjurMgHL575/gvIHhUmbiYp2ep0Y
         LT/br5Ntcnlj8qsRGl2RtTyOOvP0zwH44hp8NX+fx3rkHJPtS0mnJlIw/8vuCFs4uszR
         Bt8xnmjommSP4R0roPYiKzzM5qm7FpaHYyohcHpp7gexKdXv8vgw9X31vKaI2XYbq31r
         zHYKUVJRGd6ThdO8AyCXzCrrB2wN2H699r1DN2Xvl2Hg1KB90gG9wwaHie1WCG+wegi5
         2sRlToGpFfd+KFRhjN2UhALnPQn9OenhJuavYVkL60LRgXuGFhQYSE/5DAtTeoog1kOg
         OG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785397; x=1797390197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pi6U9NjJgGBASIEYOcPP3oHrhKIxM+T3SE20EgJX6Dw=;
        b=nNk1HAvr4Wa6n9A48R54NzQXu9fjIAo+G/+vUoE2sj/ICHNN7qgELrpX5Y9ylNFzw5
         6ojyMneF1JZtJrkrhd3d9XLfGERgHAZ835pVDWFduPGAjikbkdYJs6zQQ7nfZfG20m0Y
         5z4lo01HKJP6KHKLEcBkyUMLmYvWMBJzy8pjsykyk6dlYYMczTzshELV8AkzzNwnLAuk
         8Yj9++8Wa3ui5c81Kn6McIbkLDwYuRHJ32hkYnVgcy1PX8BxsGg7djYn1dQyGVCHOKis
         XrYkdDOxxKWtSnzHoSQzg8WOf1UIi+xia24fDB4wQLDKnCTkBkr+hnXv1/0WUJNAeh90
         9hsw==
X-Gm-Message-State: AB4q+uHDZDB3CEzhs4hT5wsDrMugxkK8u6MOJsiHB9YIOgBkuz8WkNZj
	6RwJtURLtSb7vcp9yZPTKxloswmbftfayed5xHof1vnSNaboiJGEdyw/UHWq81OvpZzYJvZ04u1
	Ui1z5AxP/B6hzXxm7h/oxb40bnuJmkmIxdRuztIIOIqEjxIn/VN3G
X-Gm-Gg: AZFdTZcRD9YOr8LsMky9wYq55wobxm7HgfyBghGwkeZdQYmky9irGWCHaStPvZFMcDM
	jn+f6lea1Jn0GyzkoUIp6R1bcfbWbx8ICexKBvs6qxBb5hg4+RZIwzroCbH/kDOAs9iNqooi6JZ
	BKFshtdomGOzAci9hY+P2etLCfYTPc8PtPHMDa2RhQLTe6hbWLsCFAQWk7g9RuxD7R3rCTwzJI+
	k3fkbLC+FnYs4FU4EP7aqJTcYgkKmmcx3/mccK0HSYbMzGd60ejgiqKY1Uxm+tvUO0S/otspxGF
	09pVuh4anAFFLEvXYAqQYSREu5MOBWejU3GYcoJZSAcNNUMcWbSwOQ2t4xtmKrQlD+paIKjaDzz
	faTahm3kMAEkMX45w0Zw=
X-Received: by 2002:a05:6870:142b:b0:4a8:ffd4:9a6c with SMTP id 586e51a60fabf-4f512fc9095mr831170fac.45.1796785397357;
        Tue, 08 Dec 2026 19:03:17 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-4f4becb58e6sm8351fac.11.2026.12.08.19.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:17 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 57D2A40117;
	Tue,  8 Dec 2026 20:03:16 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 54B13DCE148; Tue,  8 Dec 2026 20:03:16 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>
Subject: [PATCH net v4 2/7] tls: device: don't let the NIC encrypt fallback output again
Date: Tue,  8 Dec 2026 20:01:12 -0700
Message-ID: <20261209030310.1207320-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209030310.1207320-1-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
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

Software fallback output still belongs to the offloaded socket. A
driver that checks only the socket can therefore encrypt ciphertext
again, exposing plaintext.

Require skb_is_decrypted() in tls_is_skb_tx_device_offloaded().
Fallback output then takes the ordinary TX path, as does data queued
before TLS_TX was enabled. This relies on complete_skb() clearing
skb->decrypted, which the previous patch ("tls: device: keep
tls_sw_fallback() from encrypting its own output") added. Without it,
fallback output stays marked and this check does not stop the second
encryption.

Bonding and cxgb4 queue selection use the same helper, so pure ACKs,
pre-offload data and fallback output are now steered like other TCP
traffic rather than pinned to the device crypto path. None of them
needs device crypto. Update the helper's description in
tls_set_device_offload() and tls-offload.rst to match.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
the macvlan reroute test returned a mismatched echo without the fix
and passed with it. The other drivers were checked by inspection only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 Documentation/networking/tls-offload.rst | 4 ++++
 include/net/tls.h                        | 3 ++-
 net/tls/tls_device.c                     | 4 ++--
 3 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/tls-offload.rst b/Documentation/networking/tls-offload.rst
index cf0e599c06a1..1c4becb6d3ea 100644
--- a/Documentation/networking/tls-offload.rst
+++ b/Documentation/networking/tls-offload.rst
@@ -138,6 +138,10 @@ through the driver and which belong to the offloaded socket will be after
 the expected sequence number and will have kernel record information.
 In particular, already encrypted data may have been queued to the socket
 before installing the connection state in the kernel.
+Such segments do not have ``skb->decrypted`` set, and
+``tls_is_skb_tx_device_offloaded()`` returns false for them, as it does for
+the output of the software fallback. Drivers must not apply TLS offload to
+them.
 
 RX
 --
diff --git a/include/net/tls.h b/include/net/tls.h
index 0b001b8ab1c3..9998b5582091 100644
--- a/include/net/tls.h
+++ b/include/net/tls.h
@@ -365,7 +365,8 @@ static inline bool tls_is_skb_tx_device_offloaded(const struct sk_buff *skb)
 
 	return sk && sk_fullsock(sk) &&
 	       (smp_load_acquire(&sk->sk_validate_xmit_skb) ==
-	       &tls_validate_xmit_skb);
+	       &tls_validate_xmit_skb) &&
+	       skb_is_decrypted(skb);
 #else
 	return false;
 #endif
diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index fa7170cd4fd1..65478b5089cc 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1198,8 +1198,8 @@ int tls_set_device_offload(struct sock *sk)
 	up_read(&device_offload_lock);
 
 	/* following this assignment tls_is_skb_tx_device_offloaded
-	 * will return true and the context might be accessed
-	 * by the netdev's xmit function.
+	 * will return true for skbs marked decrypted, and the context
+	 * might be accessed by the netdev's xmit function.
 	 */
 	smp_store_release(&sk->sk_validate_xmit_skb, tls_validate_xmit_skb);
 	dev_put(netdev);
-- 
2.50.1

