Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398999;
	b=mOFJMDFUxAVhDDE2jZE3QOs/3C6VyNQ7HzK3H7rmWHfRnapQD2wZF/r2/vzHjLRUi52m
	 gUpXp38Iib/MNymRNzADp9atHztU29E859jygfhHvcMDWgaOdU4Of+LNJJUnPHDmbCkO1
	 h7UHUPQPpu8rDWRbWAif+rDdtQlegWIDNDlGXDZzTq/M91eoKK0aIsKxfe/L2U20EQM6Y
	 Yux3pZmAjKQRW2bp46QlR3vD9rf5sUkGyBMsaeVlPHjlOh0qhm4TuHs6L6HyEePhGxrs/
	 5HJgy86BeWLcun55LS9WCErYFYKBY1s8ARo5Tlhp02WspENBWttctgdZVSJAl13pq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
	b=uk05qWvdbnbD1ck2KJSVUCnv3I8jGJex+giyBuT/CSXRGwOCgKOqq+WLjfAoTnwPI/sa
	 UWm/kSFQi3t7Vdzucm+W5DUOjF0Z0JeGSMRfD7Pg0jhmbzWzju0KpYO6ueZHSBdih4g9u
	 aYYDMQUWRG0psslcia3ywpoSpkbr6zjsWsbbgMCNyh1LY4MkOidkesGJFyCP1ge2EdRJQ
	 B8UHWcRbe0MIog+RwujObwQC2NiKI2bG+a9mLkeg2oDtxkSdUsDPOTsJZC+D2zM4KCT+X
	 Yg7Tf4k5VnNG968ukCyhto9qnGwlTa8Ctw8Lnnb1v9oGWMhD0m2FpskKOQ4/ruHDK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093E9606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 15:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hva7vJbT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso10386125e9.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 07:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398997; x=1797003797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=Hva7vJbTfUhapCGEIkKtgREh/G2lA161aEtBf+B0wD88u8fw80gVWqIG53+3kCxOq1
         cH3/Uvc2kdzT/e7iRNn20hHDFGJl+Ec3dtPSIo7pmOXEzvlpkhxAb0ZTGpR7MUYDURvZ
         kzHUyvYxrt6s4X2t353s0yBQ8XJHJV0aCLeeuzJ9yv7So3se/6Z/q0GMQ0mClRgrIaK8
         Yfhc6zyjVBpgCaMdsVJwVgwP4ZFaKDtZ0H+3rcpSEx8iId0RI0xBnfPW1sr4iSum4qQ7
         YjCRuWj0arzvsspkyl+o85Oy0vJqUL5LbJ7go9xVtqZcMgwE5iAPsbqmqcvDLqmw1FiL
         +0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398997; x=1797003797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wTFfcXTrvs+deRrsHBJp0yOWyIPOo4AMmyOo3lJvwvU=;
        b=NUzJFbdHRnztbOY514RTFsSikGsi8ag7+wEvS9CLHRS5F3HXu5yqVdQ39zNVcFytA5
         ioO/tetQ/a0iECXx0Uikb8HyyBxMmtNPrDSTXKJcyfHOkj8rMcvj4OzraNv2Mm8/Ilcb
         j8WmuZFaJcxWWzZR+NrTw0ir1FDqEoRVtgny35ZPf1oEPKjDzm+nVpK697dDIQ5gWpZZ
         FyMkcZMDc0F0a/y2a+oZbHoPF7GZ5vMwD/XZOU7ZG6ZCNJzJcVAeDthrai5cgcPquvIu
         GH+uaBt4vlcAg2MER9/TNS1usDq0/AHRJTQKeOEZNkG7ttcOhWKJ2AV1rj2BNP/+acvf
         KMVw==
X-Forwarded-Encrypted: i=1; AL+hErFo/qw49JvPTjXd5c7zmCyswx1uqrI/+Eyan7hZPJui0DVYy8aozl7A4m5souqkcVwSGMwYxfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yN4qXIhgGMaGXNWjvQiIvitr3TP+GJ/L+CPeljDIZl9HGv4dq
	N0bJ59UBsm6WbBr49zoleeptAzFI2R+ZlfUTcDatdbXlFZtZEr88VQ+v
X-Gm-Gg: AZFdTZdn6crr6L9WO32cwQ4rJTmWnemzR14Qm8tKkRrX1lS1IW79HnDFMVZg8dtqua5
	eKep2b0rLtF8PbqqvATXVVaOjZq3INg/87LF99iXbdOyijcd9rHjlCsMmm+5Vg9ybi+NFUwalpN
	TyEi12vn6WwtsTr46EH5Pvfr9C76Pu1pSpI5yHsYq5pCSkGLEgfgr/wXTn0Vjfo5je/iIFLan7b
	CcoUyMuDBas7hYexAj0bnb5xq5DBpfJiJjHLiGz/wOfUo9rdLG50P86tC9D89ow8j48cImTnRWi
	HbuNMHIeq0yQRc5TOwjY8CajJJmOZCWOEdcqpp8sWWQUnVNfhax4bZCSC+oyBHF+SMwoulc7yUj
	jFwzg0UmvTl6GMdL1fv3IinnJSGtBHp2Rep3EZIWDQm26pKo8T3/sCW7zfjUMuyBty7Sn7hgvXY
	+O/Bkj02rZv5yMHomRpP6seF2WO5ioWMkZEJSQTPzt3Nvf7yYQUo9Jar7pyvOhaevD2yjAUuL2V
	tpasKlqo+ILUM7QTy8vrCc8z17PVeiIjeP5OvRt9MnE655wo/cFrZ6aKqzMIDErcM6JBAaVcpfV
	7rw1xN+qAHEZ5sak5uteBYyBf1YFn+QXDuDj/c48YPVSYtOyC7E12uZ6KoJ4
X-Received: by 2002:a05:600c:3543:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bbeb8bd0cdmr48748705e9.27.1796398997458;
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
Received: from debian-ql.TELEVIC.com ([84.199.255.188])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm175742375e9.9.2026.12.04.07.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:17 -0800 (PST)
From: Qing Lee <l.qing95@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qing Lee <l.qing95@gmail.com>
Subject: [PATCH nf] netfilter: ipset: do not exceed maxelem when reusing a deleted slot
Date: Fri,  4 Dec 2026 16:43:07 +0100
Message-ID: <20261204154307.178115-1-l.qing95@gmail.com>
X-Mailer: git-send-email 2.47.3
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

In mtype_add(), reusing a previously deleted slot (!test_bit(i, n->used))
sets deleted = reuse = true and jumps directly to copy_data, incrementing
elements without checking elements >= maxelem. Because a deleted slot was
already decremented from elements when removed, reusing it when the set is
full allows the number of elements to exceed maxelem.

Only select a deleted slot for reuse when elements < maxelem. This also
allows the loop to keep scanning for a timed-out entry in the same bucket
when the set is full. For forceadd when no timed-out entry was found, pick
the first in-use slot with find_first_bit() instead of hardcoding slot 0
(which may be deleted), and fall back to set_full if the bucket has no
in-use entries.

Fixes: 18f84d41d34f ("netfilter: ipset: Introduce RCU locking in hash:* types")
Signed-off-by: Qing Lee <l.qing95@gmail.com>
---
 net/netfilter/ipset/ip_set_hash_gen.h | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/netfilter/ipset/ip_set_hash_gen.h b/net/netfilter/ipset/ip_set_hash_gen.h
index 80ca523f3..fe56bf857 100644
--- a/net/netfilter/ipset/ip_set_hash_gen.h
+++ b/net/netfilter/ipset/ip_set_hash_gen.h
@@ -1039,8 +1039,8 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 	npos = smp_load_acquire(&n->pos);
 	for (i = 0; i < npos; i++) {
 		if (!test_bit(i, n->used)) {
-			/* Reuse first deleted entry */
-			if (j == -1) {
+			/* Reuse first deleted entry only if set is not full */
+			if (j == -1 && elements < maxelem) {
 				deleted = reuse = true;
 				j = i;
 			}
@@ -1063,8 +1063,11 @@ mtype_add(struct ip_set *set, void *value, const struct ip_set_ext *ext,
 		}
 	}
 	if (reuse || forceadd) {
-		if (j == -1)
-			j = 0;
+		if (j == -1) {
+			j = find_first_bit(n->used, npos);
+			if (j >= npos)
+				goto set_full;
+		}
 		data = ahash_data(n, j, set->dsize);
 		if (!deleted) {
 			mtype_del_cidr_all(set, h, data);
-- 
2.47.3

