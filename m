Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786694;
	b=nhikuAL0OOQDv/GNmDJQuPyE/XPul/l+4R6rSQRcFzjNSyd/R2/8oKtl1PxLJiSTiKsA
	 BDBQiAEzdmilPy9LNUeah/IJrrteNU1jS6SAT+gQIa5Obkn5jK551sTbkzEwhM63TbbAs
	 8vD+JFI1nugi/FPEy26xrCMeAr5LIuaIUpVsnt7KPZoQncP+x5mivMKiExhb/Iwi3o0gY
	 ZWITub2ZWeZSkhHPdDfyfFhXzHvxCt3wfhO7IuxQx6fIH+P6iAI/8ultUNZMURwC/QPOy
	 nXgBqAGp06GeS+gmkJMHsM8ITdylwLAorQVBwZkJiV+zQp5NaNsrE8lzJsf02NLxBQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=f3RSzReit//QpAW9tL7GZATEaUrrURLkH4MJ8u0Rw5I=;
	b=DK7g4M43z34luEL1HFuh3qF1OyB4BM+nbkvRMuTiTWTLF8Fmd+S+OEpfcJ2GyuGZNnQu
	 5L+NWdUQtxIavbecAzVhnEyhcKKPGTvFyR7sGxCA5erYKQHU4k0M/26J+Eaa77F4PKWrO
	 2lsyilskvA5lYpCUM5uN6zSmKF3+7tPutkaJY92wfm8OonzfttSEcTHC6JEr18Ee8AMCK
	 oFyjYTMCGX98zytZlRJP2mm530UwBH1ELibAdvqinGXTuI7zJC6hjYqhyGiBc2UpxlHJp
	 Lvk8G1F7BE0ABL6oCIApYJDH1fDCdQOTtE4GiIzn9GHbhsnjbT+LkWcHAuR93/gm6lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqaKNu5O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D4F606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqaKNu5O
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so2227805e87.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786692; cv=none;
        d=google.com; s=arc-20260327;
        b=gORwJ0QNElAgFhGZG2AtnB/gstFXwnjVduWJQVoS5UWMaRXae3HqTg6lUPO+/z6vnW
         dE47jY8eYymUEWH5ZprueX4fml1QqZP3e8He5bpTS7fuBQJ3/YdQyUmTqSL+WDXvxAqR
         h+j2vXYlT5RF2zkZgFYUStCG1Rk+DSJPKT4MoGgsbwK7vSnqpPBFT4F7w9wU1GFL92F7
         /HUuZYiz2kR+PGWlrI+0w/yyI86GMwhzOME4IUUwUOxhQEvurZOsXE1uWgiuuQmyF5YQ
         9V7TNBdcf7y6WQwdroJGr50meqnXSSS2/gXwdK/J2uuA1+30mzgLTgLeSBt8AYSlAcLX
         yUzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=f3RSzReit//QpAW9tL7GZATEaUrrURLkH4MJ8u0Rw5I=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=YDgJbG3q/kg2UO75Lym7BRco1kT3Dzn43WEcjwN5sYLUA4abWKh8ZaoIU41NXqzZ3x
         agmraqw2iIDxhOQy7mZCGXyZsvyC13de3BczW76/cYIJVZ0lrjoytIshSmt5GVqfY7XI
         OrwzKUDA4D5pFWeHwl9+1621nQXicHFIN5Ttu0CuKxFOAlPXROAjEOr5sBdN0oRksp7H
         aWLQsZD9G4yvcMSnDQaw+n7ETFGdaMWqsj7LZSpuNbjcqwqJ+ud9bJo5IDsm01nheoqU
         iSlUgAyTqqDjmaRtoIzSg1kurrbR6MX8TyP3DHZ1wBGJyyqoPfQvV2T5lYqof3et3ctl
         MoLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786692; x=1798391492; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3RSzReit//QpAW9tL7GZATEaUrrURLkH4MJ8u0Rw5I=;
        b=FqaKNu5Om52WXI2iYwdSI+bnp08IVMKdUj+wfBtqzhDn8Mn/dTeI8wHpXaJ69J3WX5
         jtDpDlEKhx8tsM0R7pv8FoxVNer15qypMopbg6FJ/r8946HN1fF0bzqXzUzw2wlycs6O
         KbictfArANRaWFUqd3gIwxSYYsUvD4LWMynjoqsPFErYim3y6r6I8aZs7stVsuSYmUqK
         w5y7A7t6NbZpglRFFwVFNKrxJ+fFsGyeIzgP7JF+vZ5Qq28BDjY40XeK1A9xllDHh71f
         OLlkVRrWv4CObx8p4nOHalqFeXWl54auwpIDlU5Pgx+UQF0tMumttT4J7+QprXff+9VJ
         xEeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786692; x=1798391492;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f3RSzReit//QpAW9tL7GZATEaUrrURLkH4MJ8u0Rw5I=;
        b=LM4ScwhyANnEwchyd2geeI5/IUxeOvsGmk0Q3xKN7EZIqent83BsxsEiqVfw9A6quk
         nPLV0Ik/AUJ91pdWWsD6T13ybYzpSawJSZXSX3QaryPuNuLbA5VQ+JYzHkz8IijBDHoe
         N54zQQivU5eGIwH0fZtSlikD0cAfnnh99I2uqXl5Xlgjf0M+fqp5vzgIAC6FOiwiAtoL
         CAzVPCk/Sr3ju1YwwYq9JnwrKlzBhS+ZebIGdU4ThR7+iYtmD4VeJpVJQ/076Db6SGuT
         tTG72zfH4lJjYtTuVg8WbryHpyJVIsTkSTAPWlD/E52oZL+FIi5AviAwHBlY0FO4brS7
         Ogtw==
X-Gm-Message-State: AB4q+uGMLUc8lLAGy1+XeEBB2knSustDwlBWyABubRfw9d41ti7k0JvX
	fj6Kx5p+kfcdBPfnK+fOMiEaIhmle0Xt8U6tQT26Ue8hZhWy02BtMvb/Ag7sFo8GIhRJ7gB8JNj
	C9pm18Gm/qsunZ7uPSbAWmUeClod6ABM=
X-Gm-Gg: AZFdTZf/9pj2kVNamKal6rpP9qm9cZuWI7VIl7ijChZGaoJwuObCQnffRyWpJsUqPX6
	ozJiaB1bYeKdX7O/ya3T+CQMoV4xdJzizNKrYGwIM0J6YR8yLM/F/IeO3vFpHPYCs45GidVYAbn
	3z7/T6o7OZxc86srYqHp26Jk2O8SfECsfZYWYB353opzCM2x7WHUzhUKFIAOSKLJtY+V9ZUH1Tz
	UQcFRhp+wHt6k0whVbuw2NP2RoeBJRNrz3YEtOy/7sNTkT32H4JwFr6Aij8/QIciw2vq+7l/Znq
	P4MZcK6l49j7TfYFUq+jy3OurlkwPOolarB3tX8coAjkrwJFIIVbNJ/dfzKa9sAf0O3xR/2y27/
	18s+6o45eeez2a+52IpOrO13L9FRe1G8bvj7Dp21DQlBUZrZ65/BcDyfarwNN4l3ye37Ty+NnQC
	aP2bIUIK+fVW9dv2t6x8RtMzbqDGlgqtwopUBoQvP8ZdOxP1+uASw4tJxPuaNSa9urPpVNd0Ku
X-Received: by 2002:a05:6512:1042:b0:5c5:6c3a:3bdc with SMTP id
 2adb3069b0e04-5c580a45e40mr971215e87.52.1797786692272; Sun, 20 Dec 2026
 09:11:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-9-ahmadexp@gmail.com> <179726814083.3136.16843063183462370311@kernel.org>
In-Reply-To: <179726814083.3136.16843063183462370311@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:11:20 -0800
X-Gm-Features: Aa3M54pZ1AQoLaK_jUIPJranjNrftFqSDt8q0UQwlD-HlCt-V8BD4tkFycXfbq4
Message-ID: <CAOQiBWMbzxHEfB27DRBSXJhbpbp3pNTVkOjb=1DuiwhWe_JzRg@mail.gmail.com>
Subject: Re: [PATCH net v9 8/8] ptp: ocp: advertise only selector-supported
 ART frequencies
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Does this leave the ADVA and ADVA X1 boards with the same problem this
> patch fixes for ART?

It did. v10 patch 12 now derives ADVA capability lists from the board's
selectors and allowed directions. IRIG-B and DCF77 are no longer listed.
On X1, 10 MHz stays available for a switchable pin's output, but is not
advertised for a fixed input. The 40 modeled capability cases passed,
and a DPLL set to 10 MHz succeeded on each switchable X1 output.

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-13-ahmadexp@gmail.com/

Thanks,
Ahmad
