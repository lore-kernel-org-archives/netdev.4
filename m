Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054497;
	b=zudc9C+ZbYxMkC18mxvg5z9MDcUzBMQU90T3+5kMhPQEtXDalw1+JM5atVnJRA184Yho
	 HhjNu99zqGPT2gcc/zkHLrzlESoSxReTEhseFQVK7rZ510noXz+CRb4/Q5BpYNAdaC74a
	 zgdj7YCiml8Qqv+g9ftZMJNttZJj4ij/2008+YiLlTTJDG0onz2vrOUiP7ejpbGmn4UsL
	 rU0HxmcE4tpULVLGNo9ZnmMO7rYyciwN2ilQcR8ovh7ajEr1YkbyA4sLDOArVTl5aW5x/
	 bSosUmGaH19Bq8LWBrJmPSpHFN7R1dzp9q6wDXSrRVNtlw6ZMlAMXstTSGVhxHtNUJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
	b=KaRHlTQLWdUR9rcIUwURG/TFIxwWB8E0Fxl1RQVhKNXf+zT7f41p7cHSEZ0PMAijwwPa
	 KRgiYs1WmLQLmsudcvEulum0FqXmHFBrsIu7OcNcw0QavMmIm559WJSWRnAwnAmkWGsQO
	 ZINr97wsVMOqYKoo91Zde+v0QEDZwDR9TVyE2HAZGH3v+UaCjMMq8FObE37dgnSf5hdyh
	 jnlzbTWjjMpr8t8jp24RA7zEUNP9nX7aLzJyWHQXEb2YM76svpYi91coG5Yc8xmaynIFf
	 XQ/rdTdgribKQk7qNp2PNj5/W7sFX3HDcgjlMq8cfI1NYEviSmdLnWkw7yTBHTjtB0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf4oqJlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E496606A31C
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E496606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf4oqJlj
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67583c777abso11101923d50.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 08:01:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054496; cv=none;
        d=google.com; s=arc-20260327;
        b=c43znxo/2tnNBJ/idp1/O9BVQSUOsuVHKkxHh8vTPExu5Y8mdMCFm8tci5IWBzuf0p
         qNcamCpnybV2s2acPI0/gdIjZnAynr59zJaPqXSsyOLkms9Bha+AuvTCLlicSDGRwCVK
         ElCesrU2Sju2Wlx5aM9loQ+NED7sHXNZgjyoaTfyrfEwV6J5ulajmvHgLFPIuaO2EXvw
         N7EmHHrhcScC8QDhGPKZWhLLPAX9XC/qbmRnxZVzO8DjpAHVFOkZRXyeCB6BqT0rD4dv
         lms9Kp1ycy2tQFUWFpptHNcRdurUWzL7CY8MJCJGyAZhTNesFhEkp8uHROl9PIZYvP/i
         Pw0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        fh=au/QxI4U3sxlrRYmA/JndtfRv9U/F/u3vkXKPPx1y9s=;
        b=OiBvDJIm+kZcGAoK4Fn6fNGGfUa6x8gAFrYy+fUcoK7uwtPi4ua5Ko6gyE0oM4QuxK
         u47pURzILryo+KMi1LrxiRi4j+vUXwvYXy6R3FL1ZMRT6VgQTcU/hcNzT7wJ0I/7vojc
         1lLAD6/R/dqIdYPQ4U4QOD9kWOiy+XpfVChFrS45V5CydcSvod9WjF5qn8tZ8rxCmV7O
         xjpKwdTLcpmnczWsSrRHBO9d36La6mNoE7iY0121QzUW+wPSfBIpWV7+IUjrojQV2t4E
         PcEeh++8uH4mJxrP8oUQlM6MUL09+FBVn4g9VyOnN9qeuPIZV6zLSajkDb5uj68Uoo1O
         kQWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054496; x=1796659296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        b=yf4oqJljem/s/qXDqS7M3KDivSe+mPdkusZtfqTXyAsFLcLOkmwHHjOr/heMnJlotO
         f2Fqw0w+Iez6d6ih+T9eMbC54UL35CLo3teUBwQ+D8aHAusPjhJ9O0HJBnP0IHJh0slZ
         dQO6BZ0KICzKGShsFmxVK9U/9+ypUcspyoP5pkJxhEBkH2EVl2g4d2J4HNETtPMrVROI
         +/Za1Ii3MyFSFy35QyGczOtozxfvDt9BVkF7QvL6S/UsZb1ypnA1V3dVEimZOq6LYRos
         wJfBIAmv850nn0qPI6k8g8w42ZsypwjPJPv4LSXSeQX34bximj1tJaP6RMIilDm8G7em
         xazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054496; x=1796659296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgQpL2+rpEXCN4fEPVC5bVZMktcK6r7HiYC3nx1IXac=;
        b=j2xBJEJ/sh1F8g+UJwvhKNCK//OkI7tQN2UMmCV4V5vnbI/FjYCXWwlErooXhMgXbh
         11P1bj3Tfdl9xorEhyX0DXrktiLz/HBoJq+64U0wR4kObloUzIW/S8odHBRcKFM+J8aa
         2vsg0kF0D27GThj1cCR9ghrJAhpp8xjAqjMypDog9/wJYlsDZ6yt1RvcSCLAZ6x/emCw
         yHJyyPlF1owbgdXV16esncRhECtSiN9y6uu29PieK4y0lxpAp+ZOyL1JHsNQyOHfIlnf
         KcbcwODyx9v2Ue+KQnUPkgTsjvcmX8nkpc0f/oTfJU0wqAHzPqrwKvKH/RRCRfVwJGVC
         XMCw==
X-Gm-Message-State: APuU4Z9jgfDTCZCj3JoTQG9muoiWpT8i9M1p1+NLjj/u7HEy0yzzy6JT
	p/2lCh0Utdr9UFa4HkPP4bR8/uFVXIp6SYigoaLJUvC+lUJzZoEc/Unz/7bJtJjEgK1+QMHRjG4
	pk/PcRk8RxwQX/qYyn5NNO1byC2twqw==
X-Gm-Gg: AZFdTZedWtb//GlEieH1l3QHxo+pqBrORPSrlsRvvuTHeXNsI7LWtkz9MUL4hzw3r3U
	IdwzlUrN5Z6HJUGVqLaXHTj4qCOdbpdQ6kyS69Tsyk1TYg9aJrbcAEp+HS889e8QKG3Ira4yfFU
	LiOo4tZtgyAbBBUugXT/GV7ogFXuaOTYoq42e7ZoeI+CeiVf+yYsdNjCetLha8RkqysN85y62cF
	kZ7GKGl+pHfanLIghESUm62cW/8ODHrPw2J2UjElz3kOmbyFnjKn0qsF17s0bBJLDdKzPY5Kolw
	Jb39J9syQp91qMF4AMEiaXYyO8Zj8WX5AMiXUKF81QgN8lIlUcJOA2Od5xqY0utzENDzpvq8K8z
	vYJe9rFuIhWrPCB5vG/QncCpotU8o8kFyBg==
X-Received: by 2002:a05:690e:450e:10b0:67c:744:f66e with SMTP id
 956f58d0204a3-67df44077acmr7868173d50.9.1796054493929; Mon, 30 Nov 2026
 08:01:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com> <179604633086.3146.5693012654455711524@kernel.org>
In-Reply-To: <179604633086.3146.5693012654455711524@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Mon, 30 Nov 2026 11:01:21 -0500
X-Gm-Features: Aa3M54rUloNA-rvZoyaZNIuLLq1RLDU4V1lfBd9gUf0Aw7FMUnu5LudFvhXqHc8
Message-ID: <CAODTFJS7tA6YM-Kz1hnT-KJzUp5JGSgXZsApM2emATFPzE9WRw@mail.gmail.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] The fix may not close the TX stall it targets.

You're right that the read is not guaranteed by PCIe ordering alone, and
I cheecked: with the burst test that shows the stall (19 TX timeouts
in 31 bursts without the fix):

  register read (IMR_CLEAR, ISR_VEC_MAP_REG or ChipCmd): 0 in 217 bursts
  udelay(5) instead of the read:                         1 in 155 bursts

So the effect is probably timing, and the read has not failed in testing,
but the numbers do not actually prove that it orders the write-back.

A fallback that keeps NAPI polling while the descriptor looks owned does
not work well: at line rate the second look finds a descriptor still in
flight in most TX polls, so it would busy-poll under load.

The robust fix is to stop relying on the write-back. The RTL8125 has a
"TX no-close" mode (TxConfig bit 6) in which the chip reports completion
through a hardware pointer register (HW_CLO_PTR0, 0x2802) and the driver
never checks DescOwn. An experimental patch for the RTL8125B gave 0 TX
timeouts in 93 bursts and passes my other tests. Since vector-map mode is
only enabled on the RTL8125B by my RSS series, I would propose no-close
for net-next together with it, and keep this patch as the minimal fix
for net.

Javen, does the RTL8127A support the same mode in vector-map operation,
and would Realtek prefer it there too? I have no RTL8127A to test.

Vlad
