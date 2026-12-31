Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798703957;
	b=qX4c+RcPTiCyVGQ4fsAZiHK4EffiRcF3FeTnd3mX9Jn8R864rLLrtAm/06oSUfUGZVly
	 s6FsJLn9S43uYC1BpDHr4HVc6Ny+naQg37wprFu1UzTM7XZSF/0uUvkmmIlxUwUKcNIx7
	 wZgT5JtEK0YgBG2De+FQpArIexpYp48LAi6zSpvZRzzvopGENXFipdjeDrNaseUyhV096
	 eVefKADXWoN7Z3KEbdMTpisvFLXc4lLvFSwZTYxGTvOAn5WC3ZlAAoTIVXJaJBCMNhDo1
	 7gdrliLrhAiGWoa8/fZ+ChjFdKsjGj53nV+IuMMW7dv9hMoR3GE1GjD7JGY6cvYx/Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BRxQWs93/3U8Phpvc8SZfPEquIV3x2MMlPPFp5/Mwwk=;
	b=oP0+mknEtzj59mU1nAr4YqU5Bfv43otByIVeTZ6x7h01K8pK9a/wSdpFTk6yXY6hZWOA
	 QeRmld32b5kXO+HuSOR+8vWW6AOJnC36zxk0ES/Q1JiqB2IOvyhBt2QHkZI9lIYXMjVhy
	 p8MJDPukqLKpXl8al033a0EVpdesbwIFmFV7nDTcXlxjEzLOKWIX+p91S2UOgBMp8SvFc
	 IVR5VBrScisD4CtDmDld4mFJP9BeqiBOcrZjtdVYri2cGlv9LuuwHhE/ojsCnsScv0fGO
	 qg3pUz4Su4ca6tFPQBrLxQs6rsYvVVL0uPR0ctDKbYd5ayX+sSbYuHWGeG2qE4ihYZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OioICr6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE5C606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OioICr6m
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf45a5ff7aso1233955e9.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798703955; cv=none;
        d=google.com; s=arc-20260327;
        b=SPDEpA2GQKKH0aqDs59O79eXwPzrxrjtDoqqvz7+76jNdziRuh1/9RyJfneNcOhI7D
         T571cUN+KhmDrv2ao/hwYZRkB+/IqgYfYipOEAL2vxm9UByPXPMQPGK8xfTaFmUnxe1U
         c4B/IBXgYbQznPzasJSBkeoDHhBoZnaC3ydt/0RvcPw79IHVsyc8dUG/dMjGA1ZZh5dp
         prWsfiZFolIv8MuBY0FkhNaWVpRgbCR15ueu5/B/HlW6dMihTDmZy08Jtb8JNs5lhh9Z
         PnSjBV72mVFgdY/gkkmhFKpvIaWTYXw1iXVzOAJEZj5GxOrc7g7+Es+cYGC8R9y4iEhm
         ZiMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=BRxQWs93/3U8Phpvc8SZfPEquIV3x2MMlPPFp5/Mwwk=;
        fh=fRLhHCa5dXOYvqXVlytJU+e5kLl/u9maybvadCRkMRg=;
        b=fEiIVTcAZ9SeYJLyDN0XvfYQFoL8osR3jLO1y2aBqzy2wIywGktfzQDuC+2G/iyObu
         ZSbV3oWV+FP/IAG9ao304i42N58+o2sjiP2tFpEJo/mUDlAAeg0BovdbgpI8CZKF7UC9
         VqDVgbyI+b9yUzpBOWr0SaQc6uUYNR91Uv8BDKWnGLM0JrJaWvcSwU9TDYP0+SADSMcW
         UXJn1trd5wKtX7ZavPEU6jMQPQYUz8vRTQbolllUqav17EoLnqaYqi+eZDsMePRlckqt
         Zn4utfE7ey4ocTRaBms9XKKJsgNGMaW6/n28S5wI/XWhG3IfkD7IuSh7Axjrvocy+1Ks
         WFBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703955; x=1799308755; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BRxQWs93/3U8Phpvc8SZfPEquIV3x2MMlPPFp5/Mwwk=;
        b=OioICr6mXMdxIqfVu3A0uoQixogXne+/o9GfGI/8Ya0nDQy+yimNESNiOYtj4N8bTy
         0ftHVwbQZi9L0A2DIhymBUMtc4HOlgxNwPA4jJonHJIGsNPjiRoxgRQAWeDaqdqJarEp
         p7x9InqaBJDyXxuXuiP2IZn3fbvuQCYVq2Ra7uGOLVrTcc31AUkCf2mWmdlX3bjmkqGs
         2SwylKcWKK4Er8nMXetFNSOWcFxzYiDQoV9WMHIWWb3NqEibJmJdrHcjU3TM97pRmTC1
         +X355fuGdHbqWisW5nVIZ+CNJkMO9cGIxYzUiPhz5dT9MuUxOd4GqPf9c9CNWSJ4A585
         7V5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703955; x=1799308755;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BRxQWs93/3U8Phpvc8SZfPEquIV3x2MMlPPFp5/Mwwk=;
        b=KQMyFr9bOpg8lLkB1iVbZHb2fjprFWoESEfiudRPiePAyQ8iHbgawR87VfNLGzIRzu
         H7PrJm7u5DHjr/+j+aoYhoWrhdDbFA9keKj90GOCg0LZvoHGO9E1Bp9cvr6XcuGnJHbm
         3kKNfWtrk1SsWdOZkWFtihb8jFNlhqTz1af/o7uttKoUWNW33qOMmHFgYtGFO5LVLNfK
         uVc7uib+kvHWyxjRG4NZXgN1gK0OtX4C/140BEhjPVNkvSzIbmAK2smKutX78ixObVjZ
         cW8jcSTeMeBMtuKoCmp0xoKde2wY1ofszbW8h28In8MZnqO8S9yl9ngJ+zwGhley5gB7
         qTYw==
X-Forwarded-Encrypted: i=1; AL+hErGa5BKVFyYZq8BRh8VktDGcf3HAGGfeY2KK3EdbImwYCREZUZwfb9AjrWuPaAZJ3Nq1DWTlJUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXUUIIFppjkqwOE2lnuIx4XU7/gIXsWHygiwOgzLNMfz+1vrtd
	gRCzRKkaQv6rt2ocqGlXFpn612wsrAT7fvby4lEKy42PVAL0bBzm5YRMy9MFMg9x9ao7+xZ6xbA
	MuNAjWMAfgugi57HPwV9rA0AtS+g5oXI=
X-Gm-Gg: AZFdTZdf1M/PXkc1ePd3HbpvPpWbTZZQAamkePeq0Iw0u5Ix3QJ6Bezqd+Dnvr+HyUV
	3nYuhow3S9ubKt5qYnQhBm2h6I+9SQQthcv9egcESeZ4hO/wnQ1K68W98jLgjf3l/j8g9c9TRp7
	C8bOAzfWfH3gRgVkDNOlZqGk9ViLEqb3NR2GXYHjVIVCObkWF8vSMdwFf8SeVPMf6Lvfk4hijru
	YJH3DYlOfIsgi5uMdBi2BHHNDAAQjWEWTuad6RrmmIpyPCG0m5A9bOAaeQbd9wVIDPhWpXm2h6C
	A8Ol6YhGcJlk20F1HALbKcPaJWZz6KeS27y1Q2DslkGQCwhwxd8v5ZBCSmxxyUEQLIL8Z8O+6/s
	RuFyrKzcpv0fh+lVxvqqZOhlYhTKdC2AyeLDtjhxXap4bUa5lMMoDBxz7XGjwvMKX/1Jsr6MyhO
	jxO3vtMYmLiKlpxpHnvbWQSKiqnhVHkTr5NUuCBaX8
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id
 5b1f17b1804b1-4bdcf80d573mr334656435e9.0.1798703955347; Wed, 30 Dec 2026
 23:59:15 -0800 (PST)
Received: from 863540050913 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 01:59:12 -0600
Received: from 863540050913 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 02:57:21 -0500
In-Reply-To: <CAM0EoMkJqQizkGPDriTidWGUnVrHoX=wSBhWQ6ZHEsYy4Ass-w@mail.gmail.com>
References: <20261226055012.2343-3-z2ad0nam@gmail.com> <179859192190.2435140.8018061068078739640@kernel.org>
 <20261230081253.15975-1-z2ad0nam@gmail.com> <CAM0EoMkJqQizkGPDriTidWGUnVrHoX=wSBhWQ6ZHEsYy4Ass-w@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sanghyun Park <z2ad0nam@gmail.com>
Date: Thu, 31 Dec 2026 01:59:12 -0600
X-Gm-Features: Aa3M54pV9k0Vmklnotcu0BecBQEJzGcY8dOdA1-wPCXWfUbSyF-YXBF2ECT5_3I
Message-ID: <CAJ3pJaVg7j=kPk4qFA2zR2m5cMWwqN3kZWXPVbAFJ_TKM-3bDA@mail.gmail.com>
Subject: Re: [PATCH net v4 2/3] net/sched: act_ct: check the link-layer header
 after defragmentation
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev-bot+sashiko@kernel.org, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, aconole@ovn.org, 
	echaudron@ovn.org, i.maximets@ovn.org, netdev@vger.kernel.org, 
	dev@openvswitch.org, marcelo.leitner@gmail.com, paulb@nvidia.com, 
	yossiku@nvidia.com, zdi-disclosures@trendmicro.com, aconole@redhat.com, 
	echaudro@redhat.com
Content-Type: text/plain; charset="UTF-8"

Hi Jamal,

Yes, it is the same principle as 1/3, and v5 does it centrally, in
inet_frag_reasm_prepare(). That covers OVS as well as act_ct and the
PRE_ROUTING hook, so it replaces patches 2 and 3. Only br_netfilter and
6LoWPAN keep the first fragment's header.

It is more than a memcpy. I make room for the header first, and take
mac_header, mac_len, protocol and the VLAN tag from the completing skb.
If that skb has no L2 header, there is nothing to restore and the packet
goes on.

Two setups that only worked because the fragments took different paths
will stop working, and two others will skip the nf egress hook. I
describe them in the cover letter.

v5 also fixes the nf egress bug that sashiko found in 1/3. I will post
it after a performance test.

Thanks,
Sanghyun
