Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654800;
	b=RElu3Ogjy6VnsY4c3Y2jBTW/ta98F/DrIQbuV0o3QYuYqrVknKaMqiB5umPWlNIvb1q2
	 oD9guuKhvoBE0mD8Q8pvUYQG/KogykTCfyFezU9+lTnAT3hQDYiy3ubq6j2Y4hGY4NwQ7
	 h3OE0IroQeIcA/SlOn2KHDgACU9tzsXa2FYzbb2B+PaXjbdwTHxOOV1mTiGeKO7qFrrFU
	 TSeEnaz0WPdJ+m7+irxU35FAk5t2ahWxfd496wBtOJA+R8xNc19qZfq2PAzRfjA0MiKV3
	 dJrJ67fnpyBt7MqxdFPyu0qvDjeov7ifz2ZBS+ICByh5CS6NF1VYuPCFhrJA8/L/CFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
	b=j4ekt5dIXpgrp3xosOEdw7vZ1p5T/fXkA0dO7+/eyEB2LqFJL4gEGg+t3zYOX4ROen5B
	 n40TZb9CEJQnSwKiCcwQxBVHsMZF2lmiFTuzypyLSdVrqMwr1dGxhdd1JWFOTxTfrYriB
	 Zg1F3VMbbGzAMvaSDvs3d1/H/mqQKtig8npddVewARdN3e4kkvbkBcK5pZDmnmqgKSrMa
	 inxGtVoRiSDA47+JFmPPjSa3I60RUXZ1RyGIardViIAC1DRbcgqr70BnqZEcT4beDLh7o
	 IGTXekQnjK0R+8gJrnuhzEWFqHpQYki6hZR5v2ZQexz5Mv+Hh1Mv3uoH2Q4LNNURbHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71A8606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so9762505ad.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654799; x=1798259599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=0GDiz7GcK1vy4+6A8WABKAq5QEfGLAGCHA8Ztk1gqj0O+/Sn2oheNftxT3pEzExCT9
         3UWDPOGflkf+9Mf3rC27qlzbKLGLypd0UDPEk7Of/GC+VeTmyQtf8160OlNcPzuvq8Be
         HxQdZqd6j4Mou3Nx/7WxLhfmFzcqTx4PwHCOOEiDHScvls0jSP90KF0n3Oa5hhChmezl
         Eor3UPZUJ/wv7QZZ+GRLeOPUhuJn/5FtWt6nYk3YMrV+2VAokuu+VjofbZntt1XrN1Qc
         NcvlMB8lFA7hI5I5Ac+IijgXt4uc54DcAcdGTJOjXbBxibnqMlD2UmUB06T/gUPs7TF0
         RPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654799; x=1798259599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=CKUZcCRW4yWlIzteA3S9uq5N2z9ITGZfyb5zDMsgPglkXW6rT/+nQ6+wDy027h0uWD
         XAG4ub/o0Wk+eyqDJ5m3ZX9kc0MlfiXwyAdGk3A7FhRkMuq0qrpbb0heqLxWTYA8vPq9
         ep4WFQF3gaUhee2/vYnprGkBQGnvDyB10uDIsPa4P60Jm//h9h/XE/LeF48BY6zfthL2
         7+a5Deg1cKtNdhQyF2TGcTfeEsZI7GMfDj9G+wjaUVLw0RXqhu1Nrk4VUGzIhprZwbIa
         nkv7UOQbdHdjEYu0TVW73OBQPYccK2zxX1hYLraP1t0oh7cOA2CA3bt9UzA9ICwXp0JY
         vJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFmDAtj9PRDtSqw/1sg9b86fd32R1skbHf9IU+zTFBREsUzgYw8eTKKXo03Rcr1p7yse9fLErc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMOf1ztyfkyJGtFHeQyktUPKfEv9tbmEzY4yWmCw3rTzcIb6vQ
	CZayNu4cuTWZ9srqhm9lYutMDuancvZgjp0cnh+vodAxgDWZfS3u7iKP
X-Gm-Gg: AZFdTZf4bQNx6U/EtYoO/vX5gO+he3CdQYRQefRgq6tGeV6mTDM3bDpz+QDsio1UImN
	TlNCNyPzhr8VXiMY/oUQKNEw8autNa+b5DZG3jL1HyKbKOsNL8h8gDokU/tfcUq83+XUgiHegdf
	P9VOKDaR/n9IirQsRL73g1f0WOPMWIqBA8enS3FL2Lq64VTseKejNZiN2rhM43pMe2GBeJjKOO9
	yffBjfjQxFCm+A6eY0UO00uThUZFHy9YDve6N4KhLzHNC0fcbqc21fHcY2nissvmEt2La6mKFXA
	uQeOQLlwzgQnyzjSwrXz86ZMgdU6cg7YZmycRQtHcBKKIpDPVZ8/p+rK4wIL1LQS/M0mRdQbzT9
	tCp0Qrsl3gPw6tNA495pM3mf2YnGW7JPf9hklSyBZXgFcOd27z2kQ1Rs0eSYQUIEoeyrF+/exiv
	xcYehWhe3YABVvnz/Hb+OFRSWhynS2wO05rf5d8cf6D97PMADm+FrH7P12ExEcTwisu4Msfl2OK
	oZVPptBoPslY9ZVxIxU/f6DgZaa1NjytTdPQisKbp1mWtV4I44c0D9pBaqVqGpbCV8xCjCLYN6M
	iX1QA42EZjOl7lWAozSQaehH+Z9UGiaYTPxJjAYDU3qO6ea7QGHP2AeWmuw=
X-Received: by 2002:a17:903:2448:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f590d922e8mr4372355ad.15.1797654799130;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51b9d2sm3245595ad.64.2026.12.18.20.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:18 -0800 (PST)
From: l1za0.sec@gmail.com
To: aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Sat, 19 Dec 2026 12:33:10 +0800
Message-Id: <20261219043310.3857143-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The packet parser initializes the neighbor discovery fields only for
solicitation and advertisement messages with code zero. The netlink
serializer currently emits those fields based on the type alone, so an
upcall for a nonzero code can expose uninitialized key data.

Use the same neighbor discovery predicate as the parser when deciding
whether to emit the ND attribute.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/openvswitch/flow_netlink.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
index de0053f..783dbe4 100644
--- a/net/openvswitch/flow_netlink.c
+++ b/net/openvswitch/flow_netlink.c
@@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
 			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
 			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
 
-			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
-			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
+			if (sw_flow_key_is_nd(swkey)) {
 				struct ovs_key_nd *nd_key;
 
 				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
