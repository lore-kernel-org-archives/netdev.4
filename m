Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410957;
	b=GIAELhSK9KoLv1x6yZkBJHviT17/VKLFgepOzHZSH5CZH+Bag5bjOLdHmhVEANqSBD7c
	 CJ5jpmA/FXJjxtsUcZ0osABL+iSM1c3pjpi4RvRefpyxvwW/LdtbdpA0qxqqBgdU0006t
	 7rMh0CnqcLQYhcjBia4EW4dSgF+73qhuv17JB/2LPLpF8M4O+nVN8GnpiJHdqJA+GNg4t
	 TXssUKtf+XbNSdtHEWihVgD/CynnX0HgPaZMY8Wnz7LoH5tEOPz2W3TVJrIMBUAcD66Ow
	 0QL3ahjeaWJLAmv1zeiMqLpy+tiiLGptaBEVjq/HSUWzHRCp1WSgH6dfwzGWGClkYNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LrXsda7Q/wV7+l2k+sGQxx8wXojvBKGw7M+uJmFtdYU=;
	b=tAFDaEFuiD9nuU0IUeYM3EdmspZpwsnmcyhW4leblJ4ku42IeM1rrQ3RjKXqG1ssD2Kz
	 oKWVcziUnZKYTqMBrnygI0T6b8js5TUkGqxDSYuaT83/2SEadqfcOT5NnZiGEjuWyhlLC
	 p2tCqv6jOFr2xsd0n6lN+SwXPs9/ZrI84oTYXI6FfBuxIdgDhD3HPB+Y0BHguDK/bQQxI
	 hoFyu7IIk6Wn6MvsiPiFnGeBWgoQZ450d0ei1g/uYniufoUqIDhbOs39ItmB29pl8TAux
	 FavA8YuKJdyv+WOLyGIQYOJGdZY3o8MOpySgQ+F3hVQn5D33Oolnz3dHHM01vGjly+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYTcSBl7;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5DB606A339
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYTcSBl7
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso1924041eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 11:02:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410955; x=1797015755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LrXsda7Q/wV7+l2k+sGQxx8wXojvBKGw7M+uJmFtdYU=;
        b=yYTcSBl7xJB4gUPL4XRlD53APksXz3ZfMYEfOL2vRwum6zxkrPn4U/ja6pxfU9aNzG
         FF3Rw2mzhCen9A1/hRg1a37jPhEzP/inv2oEVrTMY05AykDZI/mCS4pVaGJhHffN1Jhb
         WSydlTgy9p5iqMcOAQfmBz+/RhJHgHScU3JnKhv8yjKGK6DVupoXGe+JAbI+hemlEyiH
         hO8dm+coYjnsK0NOXJS6UtX3tn+/Tz+B/wPerz2YqdL7PWJmCKwz2s8zA8PwWSSiXgiW
         +Iqc0W39TNgdzABO/4SjgGQNomqDuoG9oU9hyLaUqmFFzwK23uP1gz74fV+WxzANLB9W
         KAPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410955; x=1797015755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LrXsda7Q/wV7+l2k+sGQxx8wXojvBKGw7M+uJmFtdYU=;
        b=K46xsuToans/3GFZGu1l25NnTjP3VjqQSH5+1YD+Fg1Cf75SomDJZA04c9xR6N3eOm
         hmyRKhGZFhl++7BKmUhUghVDHJMsKP7TCprcsrdGtQwEtsw/SEWfwZRvfb1kB71Z0PAt
         piRibRuCaAiiF3M2uJMtsTX9sz+Bw+fTq/ZkkC0wJf3b2J5++BQuneTbZuHdzCZmqysN
         OudH1sPL9vkghspbds8U1+Oj6Yl9tTmHKq3wvny5IKLRt3dlVxIVEE4//KpOErOhS+EY
         ZBeZkwg/dbB4sJSKYnTHRYDDQWBT+GPnK50jtNFE3xa6YI8VCXbfd6RohOkqWRGX0L94
         fU0A==
X-Gm-Message-State: AB4q+uGcYuVXi43wfbG4Zta0ThMG10Wwu4b5aRw7cajL9vJA0lcqBYVv
	QqM9VRpkarN9Fgs6lUWRV20akFcLf0qwdGYnYDQggsMOI/+xIiynHAUaACdynrF7
X-Gm-Gg: AZFdTZenxZW3RcyAP+ZOclVUtuDOjXa722zbMN5d5214CAkOJ2K3XnSYLZiGkqrBpYo
	T8Q9FhjD7YywvnqwnM8nuIx/n+nqWg50Fm15IkaDVfK9mHMLT/LKVDpF7p4soxxGzk0dHJ+9i0R
	/jcJ6ac9N47beZCMH6eZ/g9kNVIZrXi9nGx3zGhhUmV9QNfSwH0TjyRIhbKZrzHjoA/NF4WIN7I
	b8vy8nctDVbM+ziTY1wLpRqgg3kWrszUr3ZEhg9/bwVifuvJ8H3EJW5yIBNuOaX50dXk05hZWmD
	wMwT2Q8ajYGjEZaDf5pEiAM5xvL65DG4BQBJ7ccy7tX/zgfD6lDl0bSgo2Xoqv6sWTCQnumMmGg
	XvhfcU66TqOyzIjxDKWEEUyi/gJnMMZ9GGW2CNv/SHiM6w5JdHb/qYohd5WzuuQwlU2GHhiyI/x
	SEu/knYWe/3F3/LZ0B4QylRS0b+zd9eaAtkjv8zS5hbCiOg2V5kzrBVsaUERwtTi2CfLiiMovd5
	tEt7yqu2jLxZLNpOr+lnVkq5I78DG3YAcb9QSvY4/aw2AHmyxlHRVlhGNBW54zJCv09k+P9IxR/
	r1pq9AziUFMqlzSiEJiyIxi0Yv995fAYb+hV+9gyjkYtAcvtEYRzc/eX8shb8bAHs10CXKWilJa
	mmpHvYIfXxH/SHBarLELKR4xY99jj
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr3693292eec.2.1796410955188;
        Fri, 04 Dec 2026 11:02:35 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:ac2:3b38:fcf4:51a7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm10616966eec.25.2026.12.04.11.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:02:34 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	jiri@resnulli.us,
	jhs@mojatatu.com,
	shuah@kernel.org,
	donald.hunter@gmail.com,
	ast@fiberby.net,
	toke@redhat.com,
	liuhangbin@kylinos.cn,
	j.koeppeler@tu-berlin.de,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH net-next v11 3/4] net/sched: pie: correct tc_pie_xstats field documentation
Date: Sat,  5 Dec 2026 00:31:42 +0530
Message-Id: <20261204190143.633361-4-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
References: <20261204190143.633361-1-hemendranaik@gmail.com>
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

The comments describing struct tc_pie_xstats do not match the values
exported by the kernel.

Update the delay field comment to microseconds (PSCHED_TICKS2NS() /
NSEC_PER_USEC). Update avg_dq_rate to bytes/second (avg_dq_rate *
PSCHED_TICKS_PER_SEC >> PIE_SCALE).

Documentation-only; no UAPI layout or runtime change. Touch
include/uapi/linux/pkt_sched.h only

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 include/uapi/linux/pkt_sched.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
index fef848eaaab2..445a041cd103 100644
--- a/include/uapi/linux/pkt_sched.h
+++ b/include/uapi/linux/pkt_sched.h
@@ -920,9 +920,9 @@ enum {
 
 struct tc_pie_xstats {
 	__u64 prob;			/* current probability */
-	__u32 delay;			/* current delay in ms */
+	__u32 delay;			/* current delay in microseconds */
 	__u32 avg_dq_rate;		/* current average dq_rate in
-					 * bits/pie_time
+					 * bytes/second
 					 */
 	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
 	__u32 packets_in;		/* total number of packets enqueued */
-- 
2.34.1

