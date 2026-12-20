Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797785096;
	b=CdUD82sy4INyuBKrk9gZ7t8Zu3i7WWmkpvBNagYbNiEerYm5Q+pJe5tzCKcFwuYVfrnT
	 Fz96GCdci0NU6WncZRTGHjIRLiu8bhK0JGgIKblsyxGyFDUfg6nQUqL9/iS0BsD+QGsRb
	 KdW1mF0wLPBnQmrqZX8m/uWYhNanT6PlqhpmwnQ79jDRkXDfk+HlKp4ryhdoemwQc8TDe
	 jsYH5UOlkMu7aqnzOsa3G2092volNNtFtqDOwkAi2kXo8TOZWYXoFfuUHUwK6X+jG6V7/
	 Jhd/9HSmpjsyEsp0OohF+9iD/2qs3MqLhriBoRjox0nFuPBy5yYHvI4u5x2FdA7pfrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OggkXyzgAIVJC6EM40oc5z5BIdUAr72yVDu3xwJSJkY=;
	b=ezgQbepCFw3onXxatQ7344eTpeQOZj/qel+QRa809l/qiGhIZtBxEkq66wz9eWMO/rDA
	 64i7HomolvuXJRwtpKbpz+hGwaP2O7nmWF3AHwlh2E7zNSgf9EYwrsRVvRVkz6tiNA8pX
	 DYGcPmTOiXI0gaOC0s7UogajMLQpZGozdgowREVMcDzm7I2Gw7CnkGaCsFtxGCLO43+At
	 pmRELGj9igTZIQY9BDBAWZKOoBE3hgXdNgHA0QiN9cTWZmZNg4S5eP9jok6hoTq0IYJZP
	 6SOSjAIhS1qraJUasU0GpYbq1Z+slpbJ1KFuFRlNUcaeus177VqsBWVfV+OhH367MQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QbQ2TYP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3810606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3810606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QbQ2TYP/
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so2403211e87.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:44:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797785094; cv=none;
        d=google.com; s=arc-20260327;
        b=bS8iehMu75UCek7t9++5Qy4qbR1GlI0rfBdBNcd2/A4m+mUS4JFWGQH8XWsfp6idwG
         MTJuFfjHLaiC8zFPM2fo7Yh0Ok8+13FCrhbd7LtpG476ZoAhdCE2isIUnD4KyxoelWGM
         YcMbs6YiVTRUxugdFzalR2t0LigN0ikMpKTcNJygINvlOM1Gbqy6Pb/1smjBpLAxpoin
         tKE/10lDIJIM1tiK6HL1PxRHqhxHs0r9ydO+vMwhr2eG9xQnlUm09ivapHz39wTvA7MH
         SU4OTNxe12XEOLAkrpf01SbKF29FA568H4cPgfJwIePRiP9r9VYtPx4X8gwiv/FgOMZE
         tFRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OggkXyzgAIVJC6EM40oc5z5BIdUAr72yVDu3xwJSJkY=;
        fh=umNrNyVpnF+rif4ktSr3tMUY0ny+U27Z5tptjBaSOlE=;
        b=sjIRGeAZ7MreAw7z+JSkov5r90kPbggViKmoK8A2pUZ7ZeNbAvY5bJ3Pt0HzSTKbFa
         8LZyQDagiqzqP/ctHCRogbmEhfiknQwf0lH9Xlg9uQGjFl7MV0JC3/yUNSiGjA2JTR0b
         9Jf7I9xaMv24c9SCD4Ye0z0VHToAzTQJonVUWxwWGJeXZ1+NO9OhxW9bAeDiiFCpj5bl
         f1azoYODW3zaQKs2nviRAVYcs4npixIIiy6Q5+byqDmiYobNoveKU4iR/9m59v2MbuQR
         IpHwszgB+gPTvjP1mze2IMl8KXPBE2YEzth4pA6LrMjzz2FIkcwyWDGW7hiUxnXfFSNu
         v0iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785094; x=1798389894; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OggkXyzgAIVJC6EM40oc5z5BIdUAr72yVDu3xwJSJkY=;
        b=QbQ2TYP/4OIsbj3LzQKA+6npSy2KAocCb8sGWrVDf31Mpvow0f8KVpMncNfPluvkQL
         xjpHY1Z2JU9WIb+m6XQwdad61Y2t1rm6YVi0ZyuVmIG67tVKQ+bwaqQVpLqEgy5qeKD4
         QcKSZmJrx6KVMYes53iea0sp+LM29HVofZyujOvPD6C0XFieyK8BsbLJ9PxnOM9F/Gkq
         GgSkTUm4jDXrM+1fWBxg4uzcO9FL/rzD/0ArIXkGqbT80A01dXLtzMWHMey85lpi6/Xw
         m15vGGrVgOCrwZ51WXgWI9LIB12sxZ2/U0p4Hx6/Z2A4sT5wkmDwtXvoZk/nMpkQIdbg
         rDWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785094; x=1798389894;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OggkXyzgAIVJC6EM40oc5z5BIdUAr72yVDu3xwJSJkY=;
        b=fncYK5RZg2ZxGyBXUAbN2Bs06G9FTBHyRoT4U1rLOwUcWIgAW1cNOsiWLLeOmBKLdt
         TGLBH9JelePbQvoK2NwzAsA3jf7m6762pw7UYH85ImrT3KfSozMybRbU4rUofby8K2xf
         O0oo8g9WHgrowFVQQoeFpREqHFky2NNU4Yg1aAvibjh21L+/Wvc/n8ttTJcQVdlLs+7f
         1o4rvaektbkYsylMU+t2iw1FOPjKZA4TcbEj6aosdNmIUtc+TWP1RGQVSQ0smcQnjZmW
         PDei0O7q2gjVZ5m4UH/CuRKoYwea4cCidKfM7KR23onzjhCLCrL2V0r7eeDvIP7ty7pO
         XKRg==
X-Gm-Message-State: AB4q+uGCCGp4nTWz0x7KabApWwFuzIR8SxBETWsNF1kZOYTjC9imGSHN
	fY9U7T+9I1KoUb2yl3z4hWA2RZZhZVyM8Xn0vokipURRSbKor1QYiDBe5fbg2xVvZStFBGR2rGc
	89LUcvqihjf+u0Q/FDNMhQl35c2S1TTI=
X-Gm-Gg: AZFdTZdDLCX9DFW7y+v57I3nbAO1FtjHRFX61hNFmdtG0ojPLx0mMHY21qeeMcwuzGy
	FzWhhadEZix1Ox4D3FteDOMbq7we7odc0t2lZFHeTO/lUgBX7g9IKy19fxrYu7uWuTIYuRdpyah
	IbW3bPXN5qPYZk4YyrEVuVF8nlmUNKVDBdZdX0GWNsivlMUs2T9XPSdyBBwCMliBy8mCbAXKJ8Z
	7GUTmifraPqc3QRDez/PJ9yOzFwQux5ierrZwzfAKwFaz3ciHq+RXExLLh3CsfOhT1NdMSzSrZy
	Fg34YG/18/T21Ugi4XOsic91u5ABM1Bxseh4nmSlMkMDXnexrDIJPeQpcKaelS3O/VeGUajtXsL
	5STy+n/M5OpMHv3SJq9yUJFF2zZ+A8h41AG/apQvBlHGTahbubDnvEFaYjQIQYHhvDhsguOxfew
	5E5Lc7DXq8O3gHuNBFG8WuTVD4pPzwUYKHzlWxM/eXjNLrLbkCyYpQkut+9hOby6SSI/oG/9Mhd
	A==
X-Received: by 2002:ac2:4f03:0:b0:5c1:56f2:fdb0 with SMTP id
 2adb3069b0e04-5c580a9bac7mr1008917e87.34.1797785093807; Sun, 20 Dec 2026
 08:44:53 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com> <179766871018.382735.17993334834412974301@kernel.org>
In-Reply-To: <179766871018.382735.17993334834412974301@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 08:44:41 -0800
X-Gm-Features: Aa3M54riuwdpscO24lzAaQH_Y0HAAzyKsSR462JNy2DNPhVB_eoMxCqPfKtrFXw
Message-ID: <CAOQiBWPyepaUF4WLBOHidazYQigDpsyxy8UN_HcAKOU0Rj1xzg@mail.gmail.com>
Subject: Re: [PATCH net v7 RESEND 0/2] ptp: serialize requests and stop active EXTTS
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com, 
	rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev, 
	vladimir.oltean@nxp.com
Content-Type: text/plain; charset="UTF-8"

> Whether the issue was actually triggered, or is only theoretical

James Clark reproduced the unassigned EXTTS teardown problem on a
Terasic DE25-Nano (Agilex 5) using stmmac XGMAC (dwmac-socfpga). After
enabling EXTTS channel 1 and cycling the interface down and back up,
PTP_SYS_OFFSET_PRECISE kept returning -EBUSY without the series until
an explicit EXTTS disable. With the two patches, the calls succeeded
after the cycle:

https://lore.kernel.org/r/20261220103619.2151320-1-jjc@jclark.com/

James provided Tested-by on patch 2. The sysfs locking change in patch 1
was also validated separately with a local concurrency fixture.

Thanks,
Ahmad
