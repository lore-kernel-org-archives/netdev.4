Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913636;
	b=TVWbK4E91RiGfp4PbmPQ8AK87385ULUeeaEH4lSsyuZUiET6ivM0uPNAStXij2iowUdf
	 f5MFSPxjDQNAQcWza51I5xdPplDDbeH6dRa67eHE46JaMGHb9f1WNA6r5UolO3VqD+6aH
	 1k/mPEVwuF9KyBzwSAYNVZMAcnQQ3SraDlXUP8uMpqHSUFguISAceVW9jNXM+IpOsAUWN
	 9C0CxT9jMFtPvCPscCUTQxXn2esiQP/lueg3nYu/9ZEa3p3fNiTrpB0Z7QA+Q5wwkHOzb
	 8hXvbByAFqs99EtytTmXAkC0vUy2+ytlfuAThmP84fGb4Fd/AhiaWW4mvCja0mjEnFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
	b=qHpW0A1Lk62A6cIDgmQufH2qPi2dxhXVpiMRJ94XSQ2k9S04yy3VCl0AODWAeEM4ktAt
	 XfsTAMjz6bycEdAMHGDZHhT5rClv0IkCMPQCJKVYQg2fYgqfY3ARImmwJ5leIxJDs5uhS
	 ANMvYznL5TGV+znYBwsScY0jB/XbVKhE/Bt7RLrYiOP9Qa8HklOIBg9dfNAPHVHzTBv2e
	 CkrFt85rGUL5H/15a4Z06qHREuSsIbpXPz3rv+wGARuNU1ngPcssmGGzuYxTyMdgdh4uR
	 9PB6v8u7JO35jsv5Zla1Bh+zyVDn+mQnUPbfJwWG0js5WY7XIilRjb3C7Fuqfv1R7YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620D7606A32E
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8iq2Fg
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2975676a12.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:40:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913635; cv=none;
        d=google.com; s=arc-20260327;
        b=fGL267esOK+oRw/Mun2MhKVaJe+cvrIuRlDxgoI1mqPsmtUrmPRb6BHOqy37i/vvcP
         MkZ7Dahs2EeH0nhrwaPFrE8SLY6jhMTF3gpSyvzH20Yg8BTcm2ZARBIoRUEgal3QZohH
         Id7SizeJRF/YURvW9YXeZdlqrf9ktwRFx31+U1xtGSkC4NUEe+blVPJ1otm6dhqMHj/b
         6m4mpRKX5LDH6zFfBoTm4ASSEGfYuMIBxzuGbTKjAqQOFIWdMNnwps83DZP80Vnaw2xj
         skc26sOb2mSppgbvEM07r5f1Hb1UskvmuvLnmF19NNjrcn+y4gOuzSinWyvKKXIHwDv0
         pQhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        fh=i8z8SPcJ6SkWzO2H62SPSpXJMvVzs7wc77ISLeFQS0o=;
        b=MlWmH7DGQdJcE6cdFNRkMuOf7qOBlozXT4F418J3F5+P8/WfMAw1vcfSmkF1GmYvxi
         jThBcjPh1YyYwNbcscmLieU09kKZQwdec2Bk7MO0RjO6ssWyNRFuFsLEhfV8OKWEtSci
         rAmFoTU5l2tk3rrziXwFt6KLkjaXCD/s8lq02K0thYnmbXOEQMFmdFybqwiqVLUR2rP8
         8wVHorAYvlfu48WXgg/yvpwmKOZKF9qCyJq9GqVUQqWiHQpBAKFFpLISD63Z3L7nwzAR
         0JcA4393p/GLAH2/yXC1gmvX8Xya8KYPRWZ7izwGKU7WbFiy22yHTTLkcaQOo/DnbFrm
         c0Ow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913635; x=1797518435; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=VS8iq2FgCa/f+H3h0pIwNejKG9KJfc3EbQ1oEO2qouilxWjwroU57lbETqJ9QyORqk
         pKwiGJan/XsdFRKO85MflGcornjp4RgThjZ7xeo0R7paZ/UT6vGDCKjiLNUCPr4AjNi+
         fGCvbDxU0KrzVfmxuKMdCGM7upOIcZM6qRY4WYUwQgGHxmJwMImKSourdzF5we+DJgqV
         0J/UdsYExZKzO2mJwUXReAjVcacyjw8tHNo1IU4NDIZgHJqRESlViNrJf3I4Sn4hfkdi
         vNIbBWxYukpFwcMbg4guvI7UNIX+B0JqkDqXEMlfbvPJUVinWLuUjMVBPW1Plolr6e26
         YgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913635; x=1797518435;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WdYmV86RtkpgE42wiUAeqL9xz0wWqQ0/SWbeWBCPZgQ=;
        b=ZPi8678BdAJiD6FljB3iCvkOBN3UfmgoDkNX1Are4LNpI9B7/NBQ7WaoW7X+EnHi7y
         UBM+byd3SLbJlzFHKeOqGBdOYNWfK7wUSRXI4lA9OVUnukBK2amPEfBmABpyT/ajnOvG
         iESVvBrmnaYUskB6GjgOBAsyEL2MtOeIX3MnXX2sTH1tnoVrMgJtXY0R6AdiJ3M8TxQL
         gPxv61/szqgbDVCYZZc02DMFKc70w70pCSKLfEXh0jZUNW53kVJCNas6Wd7YwvKeCC7/
         W/HG3mz9Ky0dFKl9YWXTwSsEuSBrAOSTYunbAPEoMCdFtjOumm2GhhrfnDElPevKmBeJ
         NFKA==
X-Forwarded-Encrypted: i=1; AL+hErFdsCcXgKW6axdtQqTafFxFs/t3cBeN7F5MeQw3iD60p5ufCQ4Wan765N4Zv2a04Uxvm0CwPsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2leyxR1G3c81sBK/ajFCZrM6Ad/jgn+II5rptSaKgVpFP7wpV
	Xb2eKiSSFMus6SnCLpRxXkb3GRQzluG2Tb+LN129SqNq7VbIIz7tL/yDYezKiV0KJQEexdRR3K5
	XOJd86uSCJ3hMvNeMj9mVq5tIXL1NDVw=
X-Gm-Gg: AZFdTZcPKGIznP4ywe6duI5eybqOFyDKXaTl8DYV0VvxIAVdyD9bHvOMlg9Btry8EDR
	xbcH3iB6BnjGw6dhO/b8vTcGhCkc7YzoBxkVkBoDwjvUhO66nWDkihTbhckYcm8QQYDJhxpmXz7
	LV79fnlHJm++LNodOH05WA2BW+IoMxO+bBTeTfNXLyi7TTm25aC0KtMP57Ft1CjYRsrgM4OZS2G
	3px3diZNMdJeHAJMpBoZD8Tz/onR5guiBERIKZoLFOa4OYhXStSMkKdUSmo+QDgYcC9IFuaAOhb
	2ZCwGeyeWVPtsZ/C8/HzGfo9L5y+gLJAmXOsFo2y48zkRDbtinU3fM4FWrOFW84u0tQDdN7zLBC
	nzJk1pEc+JsAVx871VAQchbtxANkW6F8MQ70=
X-Received: by 2002:a05:6402:13cd:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6be65df9eaemr3857570a12.17.1796913634551; Thu, 10 Dec 2026
 06:40:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260909073136.12863-2-akiyano@amazon.com> <178902908512.219967.2016362197342682155@kernel.org>
In-Reply-To: <178902908512.219967.2016362197342682155@kernel.org>
From: saeed bishara <saeed.bishara.os@gmail.com>
Date: Thu, 10 Dec 2026 16:40:23 +0200
X-Gm-Features: Aa3M54pntG-5ABZoq01mB_i5O5zg2fHZvCojZQcVD8GGlYef5FMqXza88MQM_ZU
Message-ID: <CAHfVqdUTM91HKNgVPXbMR9SQ=4wUGTT+YdW9X-xJE_2_gXkk6A@mail.gmail.com>
Subject: Re: [PATCH v7 net-next 1/7] ptp: Add ioctls for PHC timestamps with
 quality attributes
To: netdev-bot+sashiko@kernel.org
Cc: akiyano@amazon.com, davem@davemloft.net, kuba@kernel.org, 
	richardcochran@gmail.com, netdev@vger.kernel.org, edumazet@google.com, 
	pabeni@redhat.com, dwmw2@infradead.org, tglx@linutronix.de, 
	mlichvar@redhat.com, maciek@machnikowski.net, andrew+netdev@lunn.ch, 
	andrew@lunn.ch, cjubran@nvidia.com, guwen@linux.alibaba.com, 
	xuanzhuo@linux.alibaba.com, dwmw@amazon.com, ysarna@amazon.com, 
	zorik@amazon.com, matua@amazon.com, saeedb@amazon.com, msw@amazon.com, 
	aliguori@amazon.com, nafea@amazon.com, evgenys@amazon.com, netanel@amazon.com, 
	alisaidi@amazon.com, benh@amazon.com, ndagan@amazon.com, darinzon@amazon.com, 
	evostrov@amazon.com, ofirt@amazon.com, amitbern@amazon.com, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, shuah@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, horms@kernel.org, 
	bhelgaas@google.com, vadim.fedorenko@linux.dev, dwmw@amazon.co.uk
Content-Type: text/plain; charset="UTF-8"

> > +     ts = ktime_to_timespec64(xtstamp.device);
> > +     tstamp->systime.sys_time = ktime_to_ns(xtstamp.sys_systime);
> > +     tstamp->systime.sys_rawtime = ktime_to_ns(xtstamp.sys_monoraw);
> > +     ptp_fill_sys_counter(&tstamp->systime, xtstamp.sys_counter.cycles,
> > +                          xtstamp.sys_counter.cs_id);
>
> [Severity: Medium]
>
> Should this path also look at xtstamp.sys_counter.use_nsecs? cycles is
> only a cycle count when use_nsecs is false, and the timekeeping core skips
> the conversion when the ids match:
>
> kernel/time/timekeeping.c:convert_base_to_cs() {
>         ...
>         /* The timestamp was taken from the time keeper clock source */
>         if (cs->id == scv->cs_id)
>                 return true;
>         ...
> }
>
> mlx5 and idpf both report a nanosecond value with the timekeeper's id:
>
>         *sys_counterval = (struct system_counterval_t) {
>                         .cycles = host,
>                         .cs_id = IS_ENABLED(CONFIG_X86) ? CSID_X86_ART :
>                                                           CSID_ARM_ARCH_COUNTER,
>                         .use_nsecs = true,
>         };
>
convert_base_to_cs() doesn't clear the use_nsecs, that made sashiko
wrongly claim "cycles is only a cycle count when user_nsecs is fasle"
btw, shouldn't convert_base_to_cs() set use_nsesc to false after
conversion to system cycles?

-saeed
