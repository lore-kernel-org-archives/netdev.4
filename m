Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283318;
	b=Or17+f3mBlTDD72tdEtB7hzk37hqRBpgPGqJFL3+JZHFlJ/d2m4gpCGojpw8MfdwRHnb
	 Gq4j7u37mnzWzVPRVQUf8cnVpr9VTJxqV3wTZY2mN/+8OPVbSiSUr8t6KeX88vP4OWWQJ
	 viynVQw912ETqGY7R80TpGN6r5CihWjZRceOG8tfeI2GOwYy9qTknejiW9rZUzka9cQWm
	 zAUKq+QFb+3cwOnJZXZpp8ZzhINiwL/PZmlrqtIBhj/KfPs7bZXHXrb/TEV5siavMZbyI
	 nobdJ08SziUs1pT8KKXHAWDUl0D81Iy/YsnK67cFNhnnLbwiixCjJ6mahRiT6vC9wRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6X7qdGAdoG84FBDGZsCXWKSPfhdmcTjG6vlXLOTtQSs=;
	b=zswH4RdbbHWN+rEaXYsFWHP/STNN2456WuyJRIZ4B0fqUbSMpvEpJ3MN/GTHhnts46EY
	 oGzFkPSblNFsYN1VNPc4+T2t0ZZF/+Uj+QPrLjdKcdZV43CuYosv0xiXsz1Sttuxhot19
	 fzakGouSkZqLD2CGy7AqyDjg6mpRp9GKQky2C8g7MKQOdIZUQESSy7Z52R5dMDPWAWb9g
	 yf6MDPa+qYBPrjMnksUn8bdWEohKfLe/YzPtd4JAptqx7bWq6JHmM9QczBWgKu+J8loCZ
	 khVBXE3Hj3zP8AKBvuoVSFPrt8wwyeAfHAHYKtni8WCxyqbic4hlSPWB82BzSm5V0SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=bhrguMxJ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ADD606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 21:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ADD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=bhrguMxJ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1337eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797283317; x=1797888117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6X7qdGAdoG84FBDGZsCXWKSPfhdmcTjG6vlXLOTtQSs=;
        b=bhrguMxJTnclyxhmVBGxwPGh9cjLzDtIaqKT41B0UvAAEH7HKRg5GkU8+MQqArECMQ
         EXQU8uTEhrefE/N3YWUCLoSdL+nEuw/rCRbI0hGKDSl2WMTnXEg7Y2P6eHP0uWUxdFfn
         bLsxXbHRLZRohXJzAMxpAujCFnkAtBTDRSuBt9gKPsXwp54GxHxP7xZs79ncR3afgcZV
         wltDkqicvuxDCdTD1Wb9slq/k2eS+TjTbtReKGuZ6t2S6MZAZMZsNuykjQHlzpa52PVi
         Gle6D5dU8wnZmfQ8bJvi0TuOgIje85eczlTnDLDUKYzWif6bWoCQdQGD3pL0NyD9r6U/
         T/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283317; x=1797888117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X7qdGAdoG84FBDGZsCXWKSPfhdmcTjG6vlXLOTtQSs=;
        b=ukhierF+eCz5GkAGxJmSZgnC3sQhVt2RlqAWw7feqJClojz2Ym54hoCKvfQCoSDxik
         pfVbpp7R8DtW6yfGm8wxPEdB9AoxCDJ3i+PrOmyXNl3uMPajOC5m1Tev+aIeEWrLVR4a
         myv601P4ySHMMLuRsiFUJnF9Ze21A9hXMcz/f5/KOgtZMPpgZhqMNA+/f0wnbNbH+b0g
         3yiYlJZRv+nHOivx40lhSkUNC+k5nPNnusjS921c0wln90Fl5OSYp1QzUvocyk4t1aQt
         zD2M2oA0cFsrMUGCx3LNI+IYIixPJEgormO+2tMOaqbKwUnLr0uOBQgbJzTzc70MkQHa
         IQRw==
X-Gm-Message-State: AB4q+uG80h7B/MTpqTiyvMRu+S2r72KQ+/Xt9InQfIdxQxCjes+HobbS
	YG9dcSxXuop2Qp7R2Ro01Yf/ulbXlatBJv6ewr8E3ToWyoMdLcaNlzlZfUUCX9ZQcmg=
X-Gm-Gg: AZFdTZerQMVxNSi1iPzJyYQU9D8cLsxvRGzIy8/5//Bv4C3x7drpHu/wr1OMyVUHxIU
	OTLCh4wMmQLbvg2fiRp/ivXVHxiX7V59lNOF9VE/b2RcyZaZnn1zmiw1qSiJIJ3MKuTX4n9Dg+E
	ytZNwo6H+cnyOEPB9FOhrwqJkNVPd6+8MEdv5Izyhu8FEYjKMH0DwFitUcnVMxX7s2+c5TUONxu
	7R06e9FAqV2hlL5F2xJSoIYSnRpNwGrb9DkJpI1IyP7rcHowrTFTGVm9cRxSavl5pkM00TsAiKq
	ymKCqc3N/mLBNFRZxHDF2dBBYMn4pUpMNCEYyx29EGti/7V2RXXvu4jpQw6hvLIBDR0q+MN0mSw
	wbNbHksn/OPvzYPwhCPT+4ZiRwU2sONLP1BVecf9tKVP68WiYfTsXMsVUAtBsNRLf8f5fzPvh3Q
	dDJB/WReYM7ccLPXHv7W5p6xdzSf0F1vbqpMRjHaxl2YuWkM3+GnWYo7As+llUwtTR2nJICEGKr
	09Bh57EdI5Gn5IKVDop6Ce3hKKsCHfL16dACLEJnSUAjRSD1MuPhdetpcepW1GBitOc86fKIDXl
	BP4PTZ/WHDZR5yC3pcwDNSRolOlNL1EmKEq7bFKu1B3GAYeQhvwdoYFmBCkX6+nHpRdIb9osPzr
	Va74B09IfBAzm+hsfUU1/PZ8bKPA=
X-Received: by 2002:a05:7300:30cb:b0:386:da66:671f with SMTP id 5a478bee46e88-389fc953575mr10091857eec.28.1797283316516;
        Mon, 14 Dec 2026 13:21:56 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abd14sm31490721eec.13.2026.12.14.13.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:21:55 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Donald Hunter <donald.hunter@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Taehee Yoo <ap420073@gmail.com>,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: [PATCH net-next] netlink: specs: rt-link: add the amt link kind
Date: Mon, 14 Dec 2026 21:21:53 +0000
Message-ID: <20261214212153.1957916-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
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

Describe the amt (Automatic Multicast Tunneling) link kind, so that
YNL can create and dump amt devices without a hand-built IFLA_INFO_DATA.

The types follow amt_policy and amt_fill_info() in drivers/net/amt.c:
the ports are big-endian u16 and the IPv4 addresses big-endian u32.
The set is IFLA_AMT_MODE to IFLA_AMT_MAX_TUNNELS, the attributes in
include/uapi/linux/amt.h.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
Asked for by Antonio Quartulli in review of the amt offload RFC. The IPv6
outer transport and the per-tunnel limits series are not in net-next; each
adds its attributes to this spec in its own series.

Checked on net-next 71a58f7ebc7c: the spec validates, ynl-regen.sh leaves the
tree clean, rt-link-user.c builds against include/uapi/linux/amt.h, and YNL
creates and reads back an amt relay and a gateway on a booted kernel.

 Documentation/netlink/specs/rt-link.yaml | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/Documentation/netlink/specs/rt-link.yaml b/Documentation/netlink/specs/rt-link.yaml
index 81b586339..67719a658 100644
--- a/Documentation/netlink/specs/rt-link.yaml
+++ b/Documentation/netlink/specs/rt-link.yaml
@@ -847,6 +847,15 @@ definitions:
     entries:
       - p2p
       - mp
+  -
+    name: amt-mode
+    enum-name: ifla-amt-mode
+    name-prefix: amt-mode-
+    header: linux/amt.h
+    type: enum
+    entries:
+      - gateway
+      - relay
   -
     name: br-stp-mode
     type: enum
@@ -2368,6 +2377,44 @@ attribute-sets:
         name: mode
         type: u8
         enum: ovpn-mode
+  -
+    name: linkinfo-amt-attrs
+    name-prefix: ifla-amt-
+    header: linux/amt.h
+    attributes:
+      -
+        name: mode
+        type: u32
+        enum: amt-mode
+      -
+        name: relay-port
+        type: u16
+        byte-order: big-endian
+      -
+        name: gateway-port
+        type: u16
+        byte-order: big-endian
+      -
+        name: link
+        type: u32
+      -
+        name: local-ip
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+      -
+        name: remote-ip
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+      -
+        name: discovery-ip
+        type: u32
+        byte-order: big-endian
+        display-hint: ipv4
+      -
+        name: max-tunnels
+        type: u32
 
 sub-messages:
   -
@@ -2427,6 +2474,9 @@ sub-messages:
       -
         value: ovpn
         attribute-set: linkinfo-ovpn-attrs
+      -
+        value: amt
+        attribute-set: linkinfo-amt-attrs
   -
     name: linkinfo-member-data-msg
     formats:

base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
