Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786678;
	b=EWwdIZlPTFCXiWirN9hv+w2nd+fOcAqsdAI2hd2GXEbeSFoc35d2P6XO/66isILIe8OO
	 kv7+YGFhkiH4PCe+6MtDTEDS423ELi3iloGBHyVESTjsO19wowSPedjE1qo6Dxav0zc14
	 fp8Bld1Cdv2SI1NHv+N9xFy8nZRoDMF6UC4fm6QAY2OcjK8hCHOe1Ofn8hy/n0sKQNCvm
	 xarlrYB/G4ji6tfdsIUK0GEJLsoCA1A3K6v10u1Z6XJCTOF9dvWA3+DodLxg2JEY+rGzY
	 VycC72rF54D6+L1AcasrlyUD7/FytxbvzBYyUmD4qa5JfLlsfkwRhZrnzS584gcTVdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bs6OUHG2RqpE6NEo0xOmhuB9xUlhruAe6Gu41mvqcYw=;
	b=PnxDUvaVSS9stLrHrd0fGdWXJRagC7oFd7G5nn7EUnH7iVp9QeYcaNjq/UqwA/w1SxKw
	 c06UymaNFYS0N1Y6fwCcP5ZwieoxQI4mX3FjGWAu5spBHEOO/s7+I2ZDYbkbz7skymXOX
	 2tkPuO7nKPmyt237IQZGBKSSK1ffl311r9qtgep8jC6wfiH70LJF0Jx6eW7Tkjz+luC9E
	 JIIbMzOSBDPNQ7PvuNlXYSitinTzIkxmMrmBOhuNL2Iiq1YkoiYhFqZycZPGyMXXfkzD2
	 YQLF9iwPBQn323pGGr0Heed38jPwgtgGXIiM4CmSMpE3ldx19mR4nZJ8/YtaqRwxEvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsGthe04;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F3D606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsGthe04
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b049886bb1so27300161fa.2
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786676; cv=none;
        d=google.com; s=arc-20260327;
        b=IobsDhmzEhGS8ykxuJUFxvQl2F27vy/eTK18EQi++7lA0JHQ2mm7NjhPEf0vaTfWRp
         aXfY5Ykx56N58rky+ia1aMva2Ie6A1C2aIerfkSthRpFoVYQm8p67CMuk4/MVr+Xlro1
         PmmAwhVHmRCLVXsPJi6kyStLnb++As6EGEeyKsy/4EsQDus+4TLNosABbb7MKNVvpvWX
         45M/yTZHNxCdritmlvJB0IFk9/gUo/D9GuWs/NhYIdVNx2pRU7kgkdssiJtZbaQJApqX
         f5PnSJmQ6JSzAK2Xkqk+I6pGxGydrJETLkJ/HoCNWol6WVFWdNTdSkDNgBpjwK+YfjGL
         cMsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bs6OUHG2RqpE6NEo0xOmhuB9xUlhruAe6Gu41mvqcYw=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=md5dWyV6Sp4DsaLy8cb3uqBkIwRNpdLuzxIK9JNj7vR/NR7J3NYFyDh8qs0Rc6fmFi
         QPpD2jdWruEYr3DJtIek6l1tQRQQjPMuJF9z7fDSvdf1dqBKRZ/6pmfG9bjPMnH+bw3I
         qJfC38H6ZuBzJc5v4akMc5eF8Lb2kRii1R5ZHcfiPAjfGAxlUG7o9CmgWdN3RaDeYIoZ
         pdK72YDOGjZ91CoWy1DLGQ7fvVQmjI+AponU7uh0Zk1S8co8s3AP4f/btA1miJ1EBpUb
         YC8gwBd5bf0StuUaU/kQun8Cs5J0oko5jq2Hy9ChSLVt7ymybdxoNaoL3pM5l/JjExiO
         rh+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786676; x=1798391476; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs6OUHG2RqpE6NEo0xOmhuB9xUlhruAe6Gu41mvqcYw=;
        b=XsGthe04MNR9D0uhepeEjYhTwYoC94L+sfnPJ+8nHwSXql4EZGyG2+0qdMfZPZV+pG
         JlDZfMk9rfc9eSxlT8uEu7uuFTU5PPHVLsNi3DmJ5F0u20/FuXAPHCgMT1+ilXZI8qnk
         R3zkzExOQPD1jjJCeUKSvVg9iFycyCrPEds2aoFGS9XqB4kHz+TuK6J6I+v43ffOi87j
         luXoRcMo4zqMTs6ivEx529lOMPFw2u/tzq5zz00S5j67Fz/XlyKQ6zZmgumh26fjZEiY
         PVzLyPRWWcMFGZHHQaraiPcEqt+p06Um+aSPdY6by4qRISwNh56DeLinqnyRjzZmqn49
         0vng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786676; x=1798391476;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bs6OUHG2RqpE6NEo0xOmhuB9xUlhruAe6Gu41mvqcYw=;
        b=xGOGzVqzWCmP4WX/94nEba6yS/WJd3XlnN7XD+m+b0A9xMrQ9lXltCLOkocH7+/k32
         g/tfrTpEExZM8zh8x29MBq8+PBi+0pGt1HLaN6E92U1ycwwFyy6FhPCJHwFy9rMuWfDO
         PR8IqEGfqBTxx/g61EDjB6bl6AQjD6YUTLvz1JapLVIzcGpGcMc4dlJTO9mCpkjg09am
         avHCIYNV/ApEMrBr7Mxap49JOT9WLnl3gVjQF9zhDlRJB/LNHIsCimiiLx5yL/fzfCxm
         8YJam21Fi5fOfLFSRGXpiyNYNzJjGgcoOUE6xwAdDXDFSa0Nk3QaUZHIZr9iLn+xKcum
         Yf6g==
X-Gm-Message-State: AB4q+uH3kKEV2GvjXnCJUl/N0hp8H4uviCnK1R1wCNoAjVt+RdoPltFI
	Yy2brqFe7Lu+Z2S05S9ZHK+qEk1TdOltvJpyj0fabSSizomYC0ALss6zUVy0pxvyWvKnXnJWWrJ
	jh30vt8NBitto3aMH58AOc8PziTNsjlc=
X-Gm-Gg: AZFdTZd4Eif6Bld6BN58xme3e4jzIiyQNr+YCgGPpjkw4/UQoYvAjuq6j81CRFuOo5R
	b1xUD2tEMT7wFUkCZcA4Cd4bpY9cAZ9sVr7rNJ4eeRkaNpVKb8X2b0GGqenBpg5mRXp1xJ5t4Re
	OkzXR/nrOiePbDVNda6+SZ6koTvRSN9vAYMC2T2dsoku8COf/kohBiqv6bCYJV7CBr5AMEHg7s9
	Q1y0ratQI8Ke4CI43S7lpdU+W1q007QaTKGp+IVxTZ9ccYo1qv1QNbGVLnEq77oT8HvcjUmNAeJ
	PyS8WDCut8UEmsfulUdFk/fk8nz+9UceIJ8Oizdrco1Rg86lX/poXCg2sp/gCYTm0S5EzYJFl70
	KiMZRH30HnPP+DZEHmCrj2tAfoYuQP1Bm212/4Ly2oZo4i2HebUaz/RE8gLHw5FaTXv0aHuqxtz
	0K0ty/8d4XtxwNykzOWpOe+GXd2P0ikOTPQiFRW04SI2hpzBVc+MeGpE46eTdWADA//aMR7sXXn
	Q==
X-Received: by 2002:a05:6512:3f03:b0:5c5:4a99:2c8c with SMTP id
 2adb3069b0e04-5c5808887bemr990768e87.4.1797786675901; Sun, 20 Dec 2026
 09:11:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-3-ahmadexp@gmail.com> <179726813556.3136.8963358966245030774@kernel.org>
In-Reply-To: <179726813556.3136.8963358966245030774@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:11:03 -0800
X-Gm-Features: Aa3M54qN1RsTwiUPsaQ9ABM00u_MFKrrKsmPH2py_wDk8kjs59AsyPdK-luMhO4
Message-ID: <CAOQiBWOwpjz83ugUBmduJ5hrAJ8EtQdzA0i9rfD1jj+N1+vTvA@mail.gmail.com>
Subject: Re: [PATCH net v9 2/8] ptp: ocp: program the encoded DPLL frequency selector
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> could the commit message say what
> users actually saw before this fix?

v10 describes the wrong FB IRIG selection, the ART 10 MHz output
request that could select PHC 1 PPS, and the ART 1 PPS failure caused
by writing index zero. In the modeled test, patch 2 changes the FB
10 kHz input selector from 0x05 to 0x10 and the ART 10 MHz output
selector from 0x02 to 0x10. The ART 1 PPS setter also succeeds.

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-3-ahmadexp@gmail.com/

Thanks,
Ahmad
