Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818234;
	b=IcbMOEaQ/dFCKK49TVF2TJyj7zUq7++pG4biou/T0nNmAyk9NjeO8KN24R4NICWa2oRV
	 y/v9KXEJRxcWlpYp50CBiV7wbWiSQPwTu7ezQD2nkQxq2oJT8Q1NOSE6Ib9UyQEHvKQn1
	 LMGnmRsl0dpv4NU67kPwWhAQuGus87f9hl0HaRviPSLqi1LW+AS3fhOuhdJwM4DgpD1YS
	 66UiYFIjq6rTCpjvBQCiAV/7V/A9f2oEM6tgjoguELS8gdqNLtDl6wq+CV3j0HkXJiZgi
	 4kbGNJnkwJ81iuOHmcntk+ZX/JSSwAkg1sxHJ3mvFNrCUnho7puOmC+wapKzLeOG3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BXA7GIKbfDAl2ZjYWgUgEBs1N6XT6MhxJAVHhx8GQGg=;
	b=UXSxy+gvWtUkrkWHoO2ot9iEvUw6D5GCBnEI2kLCaYktcfyIz7AkoGeHawQsmFvE1mE/
	 ZBwix5NVu9lG4BsymSXC6HVMhsuKfaxPsXQ2fGIMnyS9CDhQSXQ5xdfhElfYC43Zzg49y
	 ryvuWYFRnoM6GgW1TFPJmOW8GqyZBiXKyehhDwpYNN22IS2PksnZdQf6Ip2uCRgD3BDXt
	 BeY/9TtygZx9cxm6NF30OaYJLA38+QKs7ptitG95dRsG0gdiTS8PzkY0y2mlQphiDErBv
	 jAczG2vhs08vrpRHImkBi4/AXPiPRq73bAvoi0uLU3ol/anWBjc19j3W1cixTEMBj9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT2R+Go5;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69530606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69530606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT2R+Go5
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so342842a91.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818234; x=1797423034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXA7GIKbfDAl2ZjYWgUgEBs1N6XT6MhxJAVHhx8GQGg=;
        b=iT2R+Go54vX8iYhkPI8FA7EWrBBndjdheSffsuLe0m0UTHMGX9eA+ZimyFQIFz2XJK
         WR7kSLU33GtwvRkT6j+Ff0B8GxW+t0k+ZiePAZAJTmmA6I6TRUXVKlIAfzjkyhEZ4/j9
         kqs2lOfeKbh3fCPgkT33TK4O8UP/NPBIqrMz/jrtIF0eETqLDv9I+uOhaAlqADa9bkRv
         p4JfVhuXA8EITCAXaVXfNsM+VKRe01LRdjcHBnAH8LU6iZshEw6hs33CMPUcQ+owh1LG
         g6G3YgK6xdwN/KYgKgPz9VXNit6wNXGVHbsNXHSVzdh02+MP2jKG4rd7xKexZtYWsPLx
         DDkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818234; x=1797423034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BXA7GIKbfDAl2ZjYWgUgEBs1N6XT6MhxJAVHhx8GQGg=;
        b=MaFEwpLDQ09XibsBg4LuX0Jk/iPQqQ9jtsFIlvVPn9kGa/7WFE+ZTqIcPWatogMGsr
         HE/KNzJ4//ABtoAcJutEC8hlt8us2QoaJfrxKbfgMKeY1cskwt0+l9ieh5axTuH3w25E
         f+DOsdrQYEu/N6liVzGva62B02Q95edxemAFTqyeXbGkaygCnQH4zPlsOV4b/LZwkkUn
         /oUBSiO3HXksdVcPWg7zyN4+nJnlrH8wf8LiMNOhotc+R7LbL8h/0l9qP1Ky0lNUVtxF
         fpWOiQOd6zpIoSnmxzrBGbwmvoj6SbZ9CVfngA6wi/TVamrlNCbp2+l+ImP5HrKvNToQ
         w4Bw==
X-Forwarded-Encrypted: i=1; AL+hErEUFDSNp/UPRcsTj0RvXcpm0DQLTiO5Ov8MenqF68xYVQH7YvwtSiyuO8Bu1ku+2EnAJPggI2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPlh0AGY3zhevq9FVMmrR2qs3ZSjxJnouh24C0vwoKW41RdeLP
	mBJuTPFCaTCUSCOdYAlF8lLAgzJhf9gnMe5O5lhXLFExi/4alK1HvqAJ
X-Gm-Gg: AZFdTZcvq6CMJ6dd1B14A22hDBBcF3fJLIAZBYAujoJqIJxl7z6pwgd39B+W0CtR5NU
	zSSpgxPfVorWePDDGkwWMisl58110dUFkdGOkwuSMOVEkRAaBo5bTF0nJcn2c93eqfAmzJbqEQA
	TdN5Us4yg3Em2jPOF2zYoHGzkMK5SewJB3hkwQ0PH4Emsr7VuyRQvovvdZ4wEZ7b/31h5eqUg0P
	pkEDE9Pl07TvULsW4ciQLEytXHLE6CO4uQ0xNkNT/43zyVLCU5H91sex2g9ndfGHXBHFQRX1o3/
	pYzxNGgJJzmKBdbDiqFl83jgCNcgR0se4vttVW31gHGCjn+gtVX1LvkPFpP6Z7cHmnXi/B/nLiR
	z0W3P7+e+Qh0WWzLs9aQkuaUD5iGcy7h2GBGU5m7nQ3fz9V2jC5cE6IaqsjJpzfo0ePLknyhQRq
	Hwg3C2kGmJZO9D1jcG2kBmAp3Vtgm38gveaPm5xUariJlvyAUZ6O90kBkIXkL/kiAB9PjZs3gJB
	LtJ3Ih454KsPkKrJcN10YJ/zUNil7nq76lwQHE/NPokRweALWsrrMwnRTIOFt2eaSXcS6wyM66f
	cgVceSwI2YYMku/ETQMVH0YYaMcXDDweOjJfAjq04XOOe2nqzuhZGdI7PqJz/mEy52CFABLmRam
	pa2giyFnN2Sku5moDH9ZS8xUvcckEhaOlatTQUC+mrMITbxldqm24ANBoqGDMPw==
X-Received: by 2002:a17:90b:390a:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b86f17bbd3mr3154650a91.5.1796818233725;
        Wed, 09 Dec 2026 04:10:33 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884651008sm1936603a91.12.2026.12.09.04.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:10:33 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrei Vagin <avagin@openvz.org>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	netdev@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH net-next] net: apply the time namespace offset to SCM_TXTIME
Date: Wed,  9 Dec 2026 12:09:52 +0000
Message-ID: <20261209120952.64730-1-dennylin0707@gmail.com>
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

With SO_TXTIME on CLOCK_MONOTONIC, the SCM_TXTIME value is an absolute
transmit time that sch_fq compares with ktime_get_ns(). A sender in a
time namespace reads CLOCK_MONOTONIC with the namespace offset added, so
the time it computes is off by that offset. With a positive offset the
packet is held back by the offset, or dropped when that puts it beyond
the fq horizon (10 seconds by default).

For example, in a time namespace with a monotonic offset of 3 seconds,
a UDP packet sent with a transmit time of now + 200ms through fq leaves
after 3.2 seconds. With an offset of 100 seconds it is dropped and
counted in horizon_drops.

clock_nanosleep(), timer_settime(), timerfd_settime(), futexes and
io_uring convert absolute CLOCK_MONOTONIC times with
timens_ktime_to_host(). Do the same for SCM_TXTIME. A time before the
offset becomes 0 there and is then raised to the existing minimum of 1,
so it is sent without delay like any other time in the past.

Fixes: 5a590f35add9 ("posix-clocks: Wire up clock_gettime() with timens offsets")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/core/sock.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index aa2fc17b78ef..3dbb240db536 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -111,6 +111,7 @@
 #include <linux/init.h>
 #include <linux/highmem.h>
 #include <linux/user_namespace.h>
+#include <linux/time_namespace.h>
 #include <linux/static_key.h>
 #include <linux/memcontrol.h>
 #include <linux/prefetch.h>
@@ -3147,6 +3148,7 @@ int __sock_cmsg_send(struct sock *sk, struct cmsghdr *cmsg,
 
 		switch (sk->sk_clockid) {
 		case CLOCK_MONOTONIC:
+			txtime = timens_ktime_to_host(CLOCK_MONOTONIC, txtime);
 			tmin = 1;
 			break;
 		case CLOCK_REALTIME:
-- 
2.43.0

