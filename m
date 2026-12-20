Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786673;
	b=coIrJgf3KOyIUTHegDecburl1lhLpN7ymcuDwOmdtzQ93vzINEbkrr3JSGZ+VxJbAJqG
	 5Lruq+MA6HmBD+kHxM9uyBq+BiAMg9jL8UG+aClWODf8pp8VzidL0L+/B5ZVp36UL6gLm
	 uEVisSZkIHy/FqliKKejmGl4OYwQPxpP+8WwL8pFbxDUJZkN1b3uOlmv12sf6v4a2Ccmt
	 xDMluCGMw7vMWEV8FFRrMhbZ9DiaTZD2rTNDGG5erfw3g4NUluNGWgalrI5LvtAUVuDbP
	 tDdnWTVAMRT9kZKOmoxZjLluD5q0nMtlmCtL7drQPOYnpxJkkL1JXya39ItLurc7VuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ir85PyggNNvgebDBi1zQ0juGoT2uC1SCdTBob2O1csM=;
	b=MetvOHvRCwl43/3hkE+a+Lsfu/dltFl2tJ0SKK7bjhKO2x5xlgRDLcmZf/AyPZggxtXK
	 hkylgO7qB1kYJfifBqqmIiUGmZhbIduDVY0gklB900iWg2umwOZIN9ZHU2PWep6PLS/VT
	 FScMbieu0AifHH/qUg5L9qpq7UkHm72t4BkzFSnKz6HSK6Kmk3GO+BrFidS2FnR1qSKtw
	 7im6XnC8bb7sir9QC0/MVt4zMgsvL6GFYML5zUTI2OuguZq1zylyWk/FDT9HYUqjpOdV5
	 zHdLHH9NL15obAavjeVvxfiISJC3roYyvHbB6iNfG352t1d7OIk2nrYZWcrj6NSRs1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdbxUF2k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389D9606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdbxUF2k
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so2701169e87.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786671; cv=none;
        d=google.com; s=arc-20260327;
        b=jcIBpKy9zSg7AKoVqd0fXhy8H/npulEMlnDv1EHSfClpzGwPMCwHv6syFIa+CAu8Gt
         recJXFEdxKMwH0bwZ9zzEbbfEqTIkX1AcCIlEkoSjaHAd5+Pvth79xkqEdCySq7fOPuk
         Yhye4mZduXeUeKRjFW3h94h039CP7sH1Aha3aoNA5mwpdHOlNmtb6K9Xq2CpCXJDoW3K
         cNIfGBKBIaxbeyU0MypuiADxBqfCx5r8+XCTkSiAE5aDxNmtjPEr549PnZG4WIcVtrJm
         7amiVGF635Sd+o95/EWYcmtd7A+tluYvz2kFE3eS1c+GaDDZvTbvmlR3BvH2rI5m0GDl
         QgWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ir85PyggNNvgebDBi1zQ0juGoT2uC1SCdTBob2O1csM=;
        fh=tJP+knwqKokr0y3ZoJ129eKEtGVmHoJ/+49aJVbZvHU=;
        b=f9eJFNLo/PaqkW2Ql2FR06UZ31hPm4PbtrABrLlEVGWwmVISyCppFzixDg1gVQl004
         UOUmmGd+oHUNbFIbPIHfuP5r/NDonTjbU2KTpvF8uP/tPNOgBSRCPFUb4zSDp9ZNxaRf
         bHZfyv/HODFm68BWXlPPkVV5HFyWNoZzL2E+xH2emqVSLEFJF8zFGv2A9mDa91C2aquD
         9eEV0f+z1Ah2J9JsLysDkAY/GH2GSK7wrc+nEDJAcfmD8IHzfxJv/S+4cvscjTtBKtx2
         tkb177WBHnC8UcGikkD8MOQLyUW9ceYpo12KBOpcL5ArAfxtX1Aq1UzRezg8QutT3u4z
         BV5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786671; x=1798391471; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ir85PyggNNvgebDBi1zQ0juGoT2uC1SCdTBob2O1csM=;
        b=QdbxUF2kKoh2ajJUBH0cJp8B23MbqJOEe3Pk6pvbn8bBP9ekGhAbutJIfwbhA+28Oa
         xKGa+IiXtDZC9OLYdlZVRgePe5blhSco550yh3XdAZZ5dZXgVEH7Nnc3cketzUBZCJGP
         FAuT/OFzie9nOHlbT+MfZrRrJDtIZK3lfYv+81v06/od3miCLXUG9Hjoqi/ICunhJj5j
         MZNZXXZuQoTK8dUH3mnknp+M9E/c314j4oowiY82X00thdHZI/xKod2OXBWm4zPBl86H
         z6GPP4um/5DgmPB7/Gp20pXPmR396SLn9SfteRfAUjTbrYqPXrs7c2I4luXZQQXj0oxr
         /Qjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786671; x=1798391471;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ir85PyggNNvgebDBi1zQ0juGoT2uC1SCdTBob2O1csM=;
        b=sFCm2rjjaTgdYg6UEMVk2hmEuxIthS/DCyxFVRXO+ZzPqvHCGb9oMwy7gmDlOY8Ibu
         Me3S8PsLbHXgOMfP28aBUu2sqYi9XiGa+Wsynhqk0sk7AolOCUK6ILfLwwYvfzBrTnQK
         qzpnyme04DRsVFAKmJadKzeCtBYhcqqjx08q9K+qjctpfserfuUmPXm4jxV6jrKEKNkw
         Q0yK8z+TbYsw06XMxWpC5SBG5YzdMiYXETXfPN1MH1WmzjxG4ainJKTWc2ut/70DGer1
         vhveOAdnU1ozG/OpRjczItNGnvYE7MeiW8SiNYFu1yZbBtkMdc62onqO50FnKvfFnOow
         lOMg==
X-Gm-Message-State: AB4q+uGd/6iO31H+hEXSd4oO11DSxXx90U4RqxgroMHPcK1nEcA5+KL7
	mqYchdl/QtsygA8KdWjYEgi6IpUrokQ9M64MR43R5uaCWhEm1l/LZ47pcMsljwdXsxXpy8rdexf
	v+zVMQDXzmA4VcQQ4ky4AsWIFx7B74uk=
X-Gm-Gg: AZFdTZcHyohIDv+dzNt0tYAD9RYRQtWXLGDaQIeQVuHQNrx6HP97AS6lPOcgCvX2gsm
	eJMW6zr0NmugF8hhkb/brZWixRwkcQMB97hOYxkc8teOLHLYcjSofQ8zhpUcvy7zWbUMmTZfnb7
	YUXIzY1cj8hjzK0imUuetATIAm3CjptPMjgujWRHCMGXuRzSQDz1Cfl3Y8wZK99jYxqIFrbjL0C
	gaVsITffTnhjA5rKDVKTJ/WQupDmzUm68913BsbrM8grsVvWtbOTcQkf4S0MAxvoXJkwNrDNFLQ
	FwHbEdsIfQNMuk7g+ltRtT2fNEroETFwskf2RxTclh5NBfAaCt+VsgTiXYZerlGQNKtNP3LTOht
	xjEJXviJWswjO83JU3KYCDacrwgBdav6FkHiuCLdN40qQR+UrMU6p28gZKNhEIsO+Y2SDrm/reW
	ZbWrxM+9EdpV/KNbCy4abidyMmb/izgWAR0xOWBNqmcf1JwCHA0/rozGpctVAIyfpCAIZVbppV
X-Received: by 2002:a05:6512:4c9:b0:5c5:6f1d:632f with SMTP id
 2adb3069b0e04-5c580a450demr765325e87.38.1797786671253; Sun, 20 Dec 2026
 09:11:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-1-ahmadexp@gmail.com> <willemb.3204fe8a5867d@google.com>
In-Reply-To: <willemb.3204fe8a5867d@google.com>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:10:59 -0800
X-Gm-Features: Aa3M54pfXNvp5KRi97WOsa4_T0D2yjgS7O8aUWKR4GUWuGRufMQJBbIW7azOW6s
Message-ID: <CAOQiBWMk0GgzTKdk0ZcdQcb2gQnH8RmVh+H57Mx1XWUhtX6HgQ@mail.gmail.com>
Subject: Re: [PATCH net v9 0/8] ptp: ocp: fix SMA routing and DPLL selector reporting
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, jonathan.lemon@gmail.com, 
	milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Please address the Medium [...] findings

Thanks, Willem. v10 is posted as a new thread, with the cover and
all 12 patches in Patchwork:

https://patchwork.kernel.org/series/1248920/

Patch 1 adds the earlier sysfs/PTP locking Fixes tag. Patches 9 and 10
fix repeated direction requests and ART state after a rejected mux
operation. Patch 11 clears both SMA routes on explicit disable without
writing at bind. Patch 12 corrects ADVA and ADVA X1 frequency reporting
without removing 10 MHz output support.

All 12 patches applied to net at 48a871a505d8 and passed strict
checkpatch. The OCP and DPLL objects built on x86_64 and i386 in both
allmodconfig and allyesconfig with W=1 and -Werror. The modeled tests
passed all 12 disable/rebind and 40 ADVA capability cases, plus the
direction and routing regressions. No physical card was tested.

Thanks,
Ahmad
