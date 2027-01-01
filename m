Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832831;
	b=Ky9fXB/Q9kNqwF4SqrcqN/Q7mVmh7zKt6Gyf/BT4ZaaRhk7fXGKDVCxFxS5zz5rN23qp
	 58jAFu5OoHMnWbcw1uxTd/UZpptfBv/BkVTb3mmMVq1xAHe6W8ILU3sLvQbkirFA1VZL7
	 eP74e+MawR9+cwsdbO6mHWf0r2QT54wn/fP9CwXZRqManStItzZfYj4c6lkf3uHwriEoC
	 Yi000J+31NgLR5ZtdbafZXq9pYv80A+gRi9pX6rOlK2NUopVqa/X5JPBgLPbru9/wPAjC
	 tD2kJnQr86Xx1/LGU0jJ8HNX674BQtdo8f1E7uXl03Eupysu2uBmM+rj/hNs/dPhI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
	b=dbY/EV+gRtggfFnvsjPd1i/BdgoUz3HP++3bJITPJuaHDhAsy8errypkgJYx0LDQqDZX
	 jXoocR/Qd6Klyn3NmcVeU17tIutXxEEiXPSN/7AZorHNpadFLh8fR1nP3WgxH/zK+wu66
	 O9o5OYTNiDvcDlBRYZ3Ez6hW71t7hNjHKmcXaRZ/cbAN5iUTB1rR/8CoAvaAh3nF94IV4
	 1LVnnDI15EwzHnXpRyNubZawaz+sECVfkSDLwia49u+VqFFRhP+fKVh1VnOrMH5uEm6kq
	 t2gaDRos+t88xqumZMSvPvPlZUKs6r3LKBemeZls0Z4F20j+3GlD41RBXJH0IHH80lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBD4606A6AB
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBD4606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3TBUvNZ
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso69619021fa.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832829; x=1799437629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=t3TBUvNZt4F15Hf0PiaeSU+Nr5p8mwKc8mFDWETXN9sJLdvHDTDkpcrXtB6DgawZwj
         46wG3Pro+Hqb79QN8n4ydIo3Rx7d/KT43jE7BkMPPuHfbvd8k6PBwUPc5J5BxMg77lBR
         /VNFlHAY5t+hpZsH7p6/kd27tkyDXYb96oN6+zzc+smnm4pPr49yS18FqaGfHBnWBsR4
         43UnWGprSbVCeJYdWqyW07KeOEp/t2Gjsu10eAsVJGcAnfEDIlNGKez+oUX+wa5k6vtS
         19v9yIquoo11okb4Nj/w57pfXnUnQIBmuj8oCwXBOHD0248s/q6rWuWZthn6zMhN9kXy
         O6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832829; x=1799437629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5C+JC7Erf7X3bkDRZT6W3w58IHtlXVuSHfspJa4sVM0=;
        b=tXZJbP5TTVwchqyCT2zUn/0EZ83SPthWwLICh4THCTvgHRmHKxlbpOUAw4X9rixFk2
         CUmRQOSu1JNAfw9eXtSG52ra5k9r1rfYlU+zMSoRdP8J9Dra4hOmGXr3whszIEXkLSsP
         g04psnHumltfa8/tNy91TYTnVZUUlVWhbeaoPV24HrDWCZHaB21+WNRDYJbpqcZjruFJ
         Y/tSVlK7f4GrIOjasT9gZBsGZVnwxN/Pb/LgQVd76dKzfcs6kw2bCsy2Gb24HQfN8/ME
         6HmUDbcCCcxvH+JpnykyQfAxlo7urZ8MGznhLyYXzYv0/q1r393FT6f2USUZCOOdBFnF
         thNg==
X-Gm-Message-State: AB4q+uF+lbdc2fhlIm7AIjzfUuJpabY0akIU7HK/CUJx+Vu+S7gbN0SB
	omGjAQnTHNuUf/wJ8iCGeWMe0SywwatBghqQSGY4B1uppovcMFz+KAlELVU5UJHV
X-Gm-Gg: AZFdTZd2OiWIjXcSUnEcIjs+AqvV7Ap9z5a6Q809o9HNQuBNUaM3b+xG6B9+iQL+ddZ
	0Rp1MjjOle3jQxYcutM8XoCBUEyrq46iUwEk4xrhUwId8251tCxzpquPfrtjj8ji5b4k93VpeX4
	CtJAvibiamqXZZLifCf2gKuXUtyjWZS44j+o3vUlfZwzNXWQ+pBudiP4RUwmqUlXlcFWwci86Zx
	buU5LEGiUVCwe/CCHPEi5EvuNH1nMUdno1XpCbGPK43WxjLAIxJrjCZ8ArgvHUhrRd2RfFW4jxH
	CGy9xWXLgHApH1D3XvPi/GxF/nEaJf1AP3qyCSZqH2YWjFWPJuwhSG1gCyC1VGWiObrwMeYieAe
	PKGB+40i7HHiI9xYD3iG+US/fR0FmdTPEpG0HMFQTcZ6eNdu1RPV57/bBEMSgzQ61EWzBmTQieM
	DdqmtSW4JtORodmRjYW0F4yQUzYrkCwuJWV0msqOzzHHIZ57O+yS8t1/E/h5Wi9+QIsmeOA30qR
	xdkVPQLvdGy3+t82fgATlnOTHjd1/7J8Q0SGz+vNxhcVKMqPZMc49yq4ZI7iHODnqVuTAJ1CSnY
	4qxRLcefcUKpnnGbzmWI6B5BAOu8V37X2Fveqcz8Bh9qL/ORpMKJnUyZxRefwxnuN+JUvuivMPR
	mn+jDXDJ4fvZj0/1dfVBxmNYYarU5eRxk+vgFZUqnqrI5ah7zgWMLs1HaCS6RwI4kTJEAZNOdiK
	qGbsWSNlslu/in
X-Received: by 2002:a05:6512:304b:b0:5c7:8b41:330e with SMTP id 2adb3069b0e04-5c78b41341bmr395906e87.37.1798832829310;
        Fri, 01 Jan 2027 11:47:09 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:47:08 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 8/8] tun: advertise XSK zerocopy
Date: Fri,  1 Jan 2027 21:45:38 +0200
Message-ID: <20270101194538.934666-9-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

With AF_XDP TX zerocopy and pool teardown handling in place,
advertise NETDEV_XDP_ACT_XSK_ZEROCOPY on tap devices to allow
AF_XDP sockets to bind in zerocopy mode.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

TAP currently supports zerocopy only for TX. An RX only or
bidirectional socket can bind with XDP_ZEROCOPY and report
XDP_OPTIONS_ZEROCOPY even though XSKMAP redirects still copy
received packets into UMEM.

I am not really sure how to ensure that only TX can use zerocopy.
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 0fee4f027010..f611f134e668 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1780,7 +1780,8 @@ static void tun_net_initialize(struct net_device *dev)
 		/* Currently tun does not support XDP, only tap does. */
 		dev->xdp_features = NETDEV_XDP_ACT_BASIC |
 				    NETDEV_XDP_ACT_REDIRECT |
-				    NETDEV_XDP_ACT_NDO_XMIT;
+				    NETDEV_XDP_ACT_NDO_XMIT |
+				    NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
 		break;
 	}
-- 
2.43.0

