Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754833;
	b=QiMCiEy8yxJh/G+L/FAV7IOIHz0y4r9Z6pnmIq/AepOo7OXbBqwUw2H6a4I3IAG7Ys1B
	 +uI9mf7/cM1Tcuuxpea7ADzNDIIyQuP4RX9RjEt5uZ0jwKMBbGnNEsgaJSphpTEgkNiGF
	 Jwqi5+6MPwxhrbCB2QlMNUnDk3QFmn08mOwjT9X3trQ4uBFmRkzFs5H+d2Z1LVl37ySQv
	 WGehNVrZp5ABANBRXhy5wPC7L56e0SUZBpEdZZBwIiUXmZtYFJbiBxcjYaVY+eRtnaSBr
	 lqwCC/1+Bv8b39mFtNKJ+mivaWDRX1G0rM1xoJfT+IF6xq9a36AYMznBBDsxRBSi3VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
	b=13zTed/i25bMWPPF3SUKm6BE/S+uic5ruVZu/URl1hoAWqGwCGcnnGwq/inCJ5Mlhj/o
	 3m0M5rOj1is+N32v6JlBHWPy9ZWhRie0T2K7s6bJLdKiRXtxfftDB8rORJ6OTl/Gmh5BJ
	 NIxPr+inYudilFHL3wmBay1OaK7r0rauFeI4lEHPW4Tehk9fx50Hkee7YZTrKvhwHB4AD
	 LgysvoiFYo8lGx08+FIGBvAPnhmdHhNE6a6/2CiaUdFnpeRuVEwPn3wcjBgXS/FlcY5mo
	 BXw6tMvP8udNVlDeaJiRIu5KMtZNWNCdxL7NBmQBEpJSN5JQEcnJJpfTSVWzwitl1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8F8606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 22:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8F8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BFe2r75n
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so3160474b3a.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798754832; x=1799359632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=BFe2r75nCjVqHGbMQRFh84jHeCEHHW/Hqsiqe6SsCbr5J4jBmmk4OsPuaYcno7cdCs
         Y7RDsBkn79yOfobiPS2cWSaYI81HxzvSqYHGjMivLreEBLt7ey5+hqUo+ezMcd0H5KJo
         7lPUxGqJ5iStTjKD7yeOa5yglvh7AMcsiguBM3Krht7olqX3s3Cj1gCQ0noXip/TrCQN
         N35QkDHiXN3WuKcFlL2OLAsGMfaFJrwjY4CXN0hyyMAMiVl3odebxVFKoJab53DMQrMX
         NS5dEdEDXWvDidf3XQyNYvi0oZzzM+tADcmCxWuDqeE7k0n9KYP2ORvfHqEmEyYSmuLm
         dlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798754832; x=1799359632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgCDEfR+IVJf4d92Z1dCcpWqtsSCF7M0s7pEu0XehOc=;
        b=G+O+7rH2HAkUo+xSO8F/hQtNjUaAKEPuZYLEkmEelNygJwu9OKp0rEfNjC+s9WuZta
         wU9QSbAGTGYbxYqPIpiLbmbca672EjV5CJEUVKnMHB5h16DjxjucK+pQrZuh9+qd3rpb
         O3UKgYvhidO4AjVUP0jJPezO2xriQham1WNEhxwFc+XQh9yRA/ovvEuGpa0VnJsKcJIU
         N44zKBfRdODuAaiQhm9mj76/2RVS9uTW1zbwj7A7XtnJtpWBVisqw1XJWoaX+jugUP3J
         iHIdfdFNPxlvlLyz/d7HQHz9FtcWpYvu/QC21hma/9LzG4yhnLSUiIdMh+YLOsL7dzYq
         mc/w==
X-Gm-Message-State: AB4q+uEWl0PBwyko/Ln1WEGqjA5lemB19QS8F1M48tyTchan6TRYfMdZ
	xChWsJxDU1vUHrzdjgKs6xP2GyPQME3E6PKohMNnbLaiTFXu2EJLDrc2ruzmZY93RPXD7GGTcvW
	6GuqR2xw+x7SEdft4I0CrzLzZ66luvH20xrECzx5QzMhE5ye4B5eG
X-Gm-Gg: AZFdTZccUsipEgHQhmk3lFRF1ZjTSS6W8/PNIq3bwFn4dYqCSZIMsVVTG2ITl4tTsNI
	4IE+XrwiWAPC2UbShbsu7wTdutZb5NW3X6YM7KYS8vclATAac1FQB04y8vT6mzapzMjjoH8Dhw/
	JSbipbTQL/gAJKaRuauFz/PSzeK6jUjES05W1p1jgWaAjMV3odkLMpc1uxxGflXnf/K49NCZlFC
	w/f2D5gNHAbGgGlMFI0ZFU1Ib6oIxXw6I5Dvwb2EFe+AOrN7CfP1PvplmSDtPPK0O57EOaHVFTF
	6TJGAqnQz2oMCZokb2rcPnfc1Qf8WkivU4NNIP9IGUBW7ZmHkYFXmLBvoPxIYf74rNGi0CWTd6o
	UZjH/x0L3/Orpja541gb3jKOgIZSflg==
X-Received: by 2002:a17:90a:1649:b0:3bc:2517:90e9 with SMTP id 98e67ed59e1d1-3bc25179492mr11254476a91.13.1798754832263;
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bd280383bfsm419180a91.2.2026.12.31.14.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:07:12 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 67C0840115;
	Thu, 31 Dec 2026 15:07:11 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 6577FDC08EA; Thu, 31 Dec 2026 15:07:11 -0700 (MST)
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
	stable@vger.kernel.org
Subject: [PATCH net v6 02/10] tls: device: keep tls_sw_fallback() from encrypting its own output
Date: Thu, 31 Dec 2026 15:03:39 -0700
Message-ID: <20261231220634.2990932-3-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231220634.2990932-1-rjethwani@purestorage.com>
References: <20261231220634.2990932-1-rjethwani@purestorage.com>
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

After device-down, the bond and its slave can both run fallback on the
same skb. Encrypting twice can expose plaintext. Skip unmarked skbs and
clear skb->decrypted on the ciphertext.

To keep offload plaintext marked, backport "tcp: stop plaintext writers
once TLS device offload owns TX", commit 7a4b2f431908 ("net: don't
fragment decrypted skbs") and commit fc6d80eb5044 ("tcp: prevent
collapsing skbs across boundary in rtx queue") first.

Found by inspection. On two mlx5 hosts (TLS 1.2 AES-GCM-128), a link
flap corrupted the idle echo and caused EBADMSG with data in flight.
Both tests passed with the series.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: <stable@vger.kernel.org> # 6.1.x: 7a4b2f431908: net: don't fragment decrypted skbs
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/tls/tls_device_fallback.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 49fd9075d235..fcf5c437adbf 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -194,6 +194,8 @@ static void complete_skb(struct sk_buff *nskb, struct sk_buff *skb, int headln)
 	skb->destructor = NULL;
 	skb->sk = NULL;
 
+	nskb->decrypted = 0;
+
 	update_chksum(nskb, headln);
 
 	/* sock_efree means skb must gone through skb_orphan_partial() */
@@ -373,6 +375,10 @@ static struct sk_buff *tls_sw_fallback(struct sock *sk, struct sk_buff *skb)
 	s32 sync_size = 0;
 	u64 rcd_sn;
 
+	/* Skip pre-offload data and fallback ciphertext. */
+	if (!skb_is_decrypted(skb))
+		return skb;
+
 	/* worst case is:
 	 * MAX_SKB_FRAGS in tls_record_info
 	 * MAX_SKB_FRAGS + 1 in SKB head and frags.
-- 
2.50.1

