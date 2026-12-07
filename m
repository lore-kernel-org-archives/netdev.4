Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681122;
	b=fYo+f9CJIrjQcE+tksi2Dio35SFJG5T3LHITK2jPMuADR1MlAOT3Z8E0zZgTyEl9mLCI
	 51gse27bIIo9yzMFp4/CsefTYKiE3m80+8DvsPIBGY/X7DReMdZke9SwGpE41zOxyIh7j
	 IAO9O9n8Xg3FtdhXiGvHZwFfuYdJRzJCoThZYKDKHufxcc2g9+eF7zTvTpyEvSC/9gQ9p
	 cZ+spg0rRndYXxuqlPk7zyaQo1nHrhbiiATvG/Cj+hjJvoDtbPgyFv6sqZhxZW41Wiiw2
	 6kuFCV/LQrsgq2IV8ZDphbYmoSsX4dKranH6HiqZdwhR0histHEjyRWA6O3+HkGLD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m98d5ubXTVU6BoO7ftDV+FmxK1XfnWeOMoAbt2tJSlI=;
	b=q4rzd0levIpZxI7wK4hqSJBakSWQEc06Vn2syOKl1WuA8vtJn03LWOwKbST9rSGUnmAP
	 DiaOKJm9R6/wsq5j/mmAToW1382IyCx+LURjpxe12hE6jV0Jyc9itBIIpoBmTDoNflo11
	 UKqwdNrSqO3sy/Mf2Vevmw5J04ZjC5jhWC/iek3ZlGvQIC9fZfSibGwd/ZB1OpTv0vAcY
	 rlJIhS838gfOsHDvTnIZ3gZ/6giEYoza/VFmsuxQclATmeQHaHwr4Hg7LCMo87MdKAPxz
	 bfV7s1xEk6rLjMHMST37yi/Duruiz+nT6148xv7nZE2Kgyo8f6n/llnDNPUKHR4isGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi1cK7Zc;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532DC606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 532DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hi1cK7Zc
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso3971631d50.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681121; x=1797285921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m98d5ubXTVU6BoO7ftDV+FmxK1XfnWeOMoAbt2tJSlI=;
        b=hi1cK7ZcvFG1RWd+n9jkMQK4Ra2RSDHT0b25BJlm/MtcjN6m7uFojNLXbsTwq6M+KX
         3dQdNhQ98RaTJP3w+KZBfuN61NR/KXBeEwKfsKvpzl5OYbNoAhsRkmuHfSARpszRm7oS
         jdVfiYd6Q3BaKT05TXvmolKjteXVb0jsPk4OHG9jzKnjujp9cr4dV/PiG3JAsIgKfKTi
         IfOYzPWUJpoDErp9fFd+NzQlS9YsO7btK1Jga4d3ewnLJdbmwUh5xG6HtK9y0QwCR3wY
         58AM64Fsph+ecjGcmBX/4lc7vcF/752yLMsN2XWZB+w1Ekko94keFM7zTotDubLgZGU5
         9nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681121; x=1797285921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m98d5ubXTVU6BoO7ftDV+FmxK1XfnWeOMoAbt2tJSlI=;
        b=yI9iW+ffFJ8Ezr88hB77/TIzM54oJPopHHWHI7mXGwdA+uc8fVJ6SZ/QXdiwm4GMzx
         Zx8HnRDw4pAcygf3levD3ZlMe7zmIKRGL9uC9odK0B9u45P8q2lKd6qTf137F6BrrEVE
         Smk2ByW0bmEiQwEJ5CuHzJW8HInxcGSHhIzZcfRp/T98EY2YeyNgJaFTmvU3kR1+i/58
         Amb2IfMB33a6APnJFvG9vkzz7Eyjf5SmSIp7sVBH3JWId0A0DQC3r6bhrbnSKdb35qqY
         VuAQZtepSZBD4QC3qtDbObTtJPITiWG3mCecKGrTDAsWNiUdkLHnKIGd6L0uYmWbpvWF
         9Rsw==
X-Forwarded-Encrypted: i=1; AL+hErEOdnARCbNLra3ZS3hn3K8XelJtoa+sgNKr9zzYvriBHvPGMiLXyYjP5Pr9spHD5V/6o2rfC6g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm2oEv4JeI29F54RoZBDLebx3D0ORNjAz/mV6sTNmeq0ha6AC2
	XZReZvBIXeOVYKDyiUgPuxMADVp/ATxo3YzDbQ6UhychLH2WM4dxIh1i
X-Gm-Gg: AZFdTZcnVwjVVS1KrEo+bFbXkt+6Agq+7ARX12LhCdMH+UKP0eLkq+tHq1BcxpyYk48
	2YjcisBHaJoCHn7A9oDuG6zUNxANxC/SY134kpmAHKBhdXG+buAwfif6DqqEoG9ylDao+g4HWC4
	Zd8OeRVRmNQo/dH8T3Hfn3ZiebQm2IVzF6QTlBSXA1xrJXF0oYuDp7bBxAtNAyBlL+1TzLcQOtV
	ltsCYEaNqHwdsqcfEtEh7b3cdWZ3+imv/wAg+7w8qI22mrMD1+tzVfBTR/PwQShhjzCS1U3fKUK
	WcHJskWee0SXj7IPU/OkDKoTRrsz+EtLS3knxDY8A8obtRZTtzLVX6hqGSRUwxcm44l5HiVDyIv
	o3eH5OnlALnIRvgv52vEPuoJ9EWKEztJOT95UU87s7z+FtHtyeACfSYBKJkVLq/nGMIo2soA//P
	xGxWjNyRbsQKANBjPR6d9Oby1zfRk2C17IsjF8pnMAk0KI1wKFidq9WDr1//qfYYwiAzJu2MT5w
	2Gt4nyFVCul0gs/P6xSYGsrGPAUTwqQofSL8L7MMyCDGk3GRRuL2UNbF0zXmq7p9tKYUukHFxwc
	aHnxmKBvR08=
X-Received: by 2002:a05:690e:b8d:b0:679:a898:7d8c with SMTP id 956f58d0204a3-67f6ec641abmr4510803d50.28.1796681121384;
        Mon, 07 Dec 2026 14:05:21 -0800 (PST)
Received: from host.arpa ([2600:1700:7c:96e0::46])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be022f9sm5019290d50.1.2026.12.07.14.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:05:20 -0800 (PST)
From: Altan Hacigumus <ahacigu.linux@gmail.com>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Fred Chen <fred.cc@alibaba-inc.com>,
	Cambda Zhu <cambda@linux.alibaba.com>,
	Philo Lu <lulie@linux.alibaba.com>,
	Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>,
	netdev@vger.kernel.org,
	Altan Hacigumus <ahacigu.linux@gmail.com>
Subject: [PATCH net] udp: avoid creating duplicate reuseport groups
Date: Mon,  7 Dec 2026 16:03:07 -0600
Message-ID: <20261207220307.67956-1-ahacigu.linux@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When a UDP socket bound to a specific address connects,
udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
reuseport group. The socket remains in the port hash chain, though.

When another socket binds to the same address and port,
udp_reuseport_add_sock() may find the detached socket first and create
a new group instead of joining the existing one. Depending on the hash
chain order, this can leave the new socket as the only receiver, while
the existing group receives no traffic.

Prefer a matching socket that already belongs to a reuseport group. If
there is none, fall back to the first matching socket, as before. IPv6
sockets share this code and are fixed as well.

The lookup during bind() may now continue past connected sockets to
find an existing group. The receive path is unchanged.

Found in a KVM test bed without error injection. After four SO_REUSEPORT
sockets joined a group, a fifth socket was bound and connected, then a
sixth socket was bound. The sixth one received all 4000 datagrams, while
the original four received none. With the fix, traffic across the
original four sockets and the last (sixth) are balanced.

Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
---
 net/ipv4/udp.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..e93a71a87799 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, __u16 num,
 
 static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
 {
+	struct sock *sk2, *match = NULL;
 	struct net *net = sock_net(sk);
 	kuid_t uid = sk_uid(sk);
-	struct sock *sk2;
 
 	sk_for_each(sk2, &hslot->head) {
 		if (net_eq(sock_net(sk2), net) &&
@@ -229,11 +229,22 @@ static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *hslot)
 		    (sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
 		    inet_rcv_saddr_equal(sk, sk2, false)) {
-			return reuseport_add_sock(sk, sk2,
-						  inet_rcv_saddr_any(sk));
+			/* Connected sockets have left their reuseport group.
+			 * Prefer an existing group over creating a second one.
+			 */
+			if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
+				match = sk2;
+				break;
+			}
+
+			if (!match)
+				match = sk2;
 		}
 	}
 
+	if (match)
+		return reuseport_add_sock(sk, match, inet_rcv_saddr_any(sk));
+
 	return reuseport_alloc(sk, inet_rcv_saddr_any(sk));
 }
 
-- 
2.56.1

