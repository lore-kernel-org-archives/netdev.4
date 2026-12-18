Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632544;
	b=coka/iixFOsUE76AV4pZOg/aZlfj837zGdiaP7fAws4UqkkxEWzNsaxbNrcuTD5MQGb6
	 bOKFZXlZmp6B/sohN1rNT4l76mr84GlEynP6gE4HJCEbD9VQ2NEJ5oaIUNTvPjOJ8inMy
	 EuWFyRa1u5siFcklJ2J5rmG6rJv+u9jxfsUlujbihgq9HNvhpd2f2ufaciPUOdP6FgGVo
	 CJ59Z1X9PdNy2tKSgao9WL9YW0mstq+aXaDVochQ6KYom0/Jw611ml191OEwLAW9IR2wA
	 WIsd56sD9fYKdOHYfi8hZmRXY30XgjZgIqfhqRjceMK+bQ/dLTmZ72EqcMGinxRGcbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
	b=HCffMB0POkb+cuYdTiOOS/eMfQaUxsvVo4pGenkw9qX+M1kYGEKp68nfTxwpspf502wE
	 s/uRUgo3uS+kXIH4QkwM1JpcJ33gpyLl1JAb/WmIwPmCNBF7+x688zuQbiXGA0IHnwKm7
	 cV+PzRy41cFI9aYWx+nCY2ogvpVTx9h8pK8Cq+PUXPh59jGYJbxmzYM93PpP/n0MCOSQ+
	 NIws+cvrUhir7HqJwoXYopj6xaoG7tJJNIrvjPSQOey5Bcworlo8QDaW+1miNzOkkEUcJ
	 GitZgo9mtW1ksDOZ3fuarxq6Q6Eu79kg4K6NO7o9RhVGd/RMH5pz5u07bVW9ZoCno7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E15606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLIY4EC5
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4c1ff2eabc0so115776b6e.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:22:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632543; cv=none;
        d=google.com; s=arc-20260327;
        b=aXWlm69v1NLUrl1fKHEvTN8CBMmWsz9Et1nKbSt+sV2kbwq6TiAk6tVwqQW75STFTi
         Uep3UcDBBHW6cgn86oZssRYKnZArH6OkJcxi2JVGuAyglpwqBZ8zZN+2UELCSNUVD6Ts
         xnQWwIAjYb+Ypn75rNAf0TxzR8pI+XoMCv7eeMd+EBhC0krWpZ3q1Gou6JvHH0pFuDr/
         s/m+3hwpkPrCIEc0v6zrYV37cA35+gjIJQoZiOdOAcpg+QLDZIrY10B1QW55gILC6JsU
         0qZnxm9J4GULzE2KyRoXMBDJpb2fh3SBAWy0X3jx0kf+t6A1jqW1Xr/eAK7GPHP+rElK
         Sxcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        fh=L1aPJhQ6MzcQfrMU7kIs0qObzhniFH5Mdk5mbku8cdU=;
        b=Vv2URHV2bw8XuzGrPvDjHbelIk6gkLmFIwKMI3DgWqJkFWJ9twfZCLxvCA7+zKBaq/
         TZ9UkW4gPz7qs7/5s2QWKI7bmTN2iw08LuIkNpakd5rm6TKDe2pEJLGEeo595MLQajdj
         PDF4PDDjUJfzBX+OSrvE4OtVWO28DgOTzSOplskfTwiMNBk1WkgWbJKlwQyC0jofHw9k
         NvwpgKTSwPWdRqGkvSqxsaNNqaBrxLU5xCwyoNQsL2Q0XtTrz0BTtyQ4We5quJIVaj8T
         d6dOKfTyo20ae9lY5hRaD7gQilEEEXsE7lBugyJzm6UcVpVGw43V8opoQrDUw50bHuOt
         Jz8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632543; x=1798237343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=HLIY4EC516/RmXEYoZvThAEWpdeYm1jmCiY0L1+MRKUCKrhUQQw0us4PX/1zleTrtl
         b6UH7lW/8IMgsHNJeDbDnOfz17ZtiA7oP9I9IGB0CpBH+bfLhwK3D9SVjYCsx4rEzIJ5
         bWtmxZHh/gb7KEJzyJy+qkQ9cvqHg/174qGNA2rm0dOckSAoDmTVP6W0dY5CflvbC9FW
         gO+JS/UfPxrczhveQJu0AHlWP6G5I4+vyS81fC+vFS6jwyUXtOI5q/FSPDpapLCTxAve
         XeuH6iIok40aRN/TCnUz8ux5YzDcQbBAPQ6ole/aQVydUAHLgcqKSzq4Lndk4NQfGTDN
         ss9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632543; x=1798237343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z7YlJsm/O9QcVZqpH21kumPDGjqc4r7YkS77FOF+lcs=;
        b=u41o2LmevbE2M6M0Gd37B4KRgOsVbRTxpJMoIMN76XJDuEojSuysZ7GFFHCM4+zmjG
         jx7yXIP3OIwcIz/wD1sQJuNDXAEOmByuvRKcwcenvOaFP2uwVuNxpZqmd9G/0Mg43Y1c
         NRn9qVIySuNucAnGE5ICzN45SidEvfOvJJjBC2t2wCInLs4iSoc0QOSwVsejkdKD5SH9
         aAg7eUEEyyY9wFNKmJIQGvu9U0DtJ+1Ab0RDKdzx5491K0ZXUSr9icqw8nQqZrxreN8d
         8VJNwYIKSeo8a/q6jEAyJ+aikqOKjiScwB66RoRT5BX8wSr+6dgaD8TvcJt06NvjS465
         P87A==
X-Forwarded-Encrypted: i=1; AL+hErEO9IqZxJShTKuXIG6NxJnIRjnYRVXZpDuOuuVcu9V+AloArGMghMLcH6gaXUx/UgHfiCt0tK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiVwjD37w2n8RSRm62XH9XJ90y8hivH1oRJIVEr553GIDVQdYi
	y5BWKMPOt7wR34junPpzGFx0sFCqPia+LYPa0zO/MqubTgYs119Y/Y0r7QmdtCLFzyKbN+vxyB6
	lj53KXEZOM8yq7wPMYbKIwlXkRk5ZGAY=
X-Gm-Gg: AZFdTZf2e/20EKF+8ECvvi3aMgxEm3oEqIm+exiSxfkkYXWQu1ddyJONFYcYO4qvkTP
	78KTQk9vrFVdkmdvQYvMeYvrv7BPbQz6gVapNsAzz2y40RHHWzJ9RNkImyT0v0O4gsygWqNvf2p
	F9olaywyxOuGHIQ6IVFDkrnEYW7+lT2eHq6Zv7ewnTgvRzqomZ1Eoi3/Nl1CQWTLha3KmnrGT8g
	+cqRhOsaD4f6PKNXnP3bHRHtCvi6BQfAtfRAyH11+4HBxi05q7KMqGa38Vw84vUF6lErk9UEIgF
	nvuBHY9xoeMHXpgUdI/urt5KAojuROKSxcNaQsPruPfTznWNuFF8/52sB61kowLmS5dtIGQ+irL
	VMoflsO8PB5DbXrVvDAwL+vwAOcM8dvG1Eg3dSMcBLPyItVSCCG0kALD/sG0DesoOziP9hMwkyA
	==
X-Received: by 2002:a05:6808:8412:b0:4b5:7880:14ef with SMTP id
 5614622812f47-58542d0093fmr90407b6e.6.1797632542657; Fri, 18 Dec 2026
 14:22:22 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:22:11 -0300
X-Gm-Features: Aa3M54qHu8_hWQYZhjoFhcGRXoaehdyGeM_-Z_YcGL0o5tnQ1aac9KUEV8Mr61U
Message-ID: <CAGSyskUKQHbtG=L=drv0fkkrN7nAzJ2ttcqgPea=eCq2Q=JEmw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
>
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
>
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
>
>     sysfs: cannot create duplicate filename '/devices/virtual/console/net=
cons_target_0'
>
> and the target gets no directory there, so its loglevel can't be set.
>
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole=3D are created first, so cmdline<N> still has index N.
>
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
>
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
>
> The netconsole selftests still pass.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Link: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com [1]
> Fixes: 0d97bae9abbe ("netconsole: register one console per target")
> Signed-off-by: Chris Down <chris@chrisdown.name>

I would have kept the console name as netcons0 (without the
underscore), but I guess that is just a personal preference :)

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
