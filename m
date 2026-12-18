Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632629;
	b=J7JzkqZ1BzbDAQvhS2JsftezkWBeWJlA0FZQmsQbdIpmKppsgwqQEr5nCHNQvUFUm8R4
	 aBSWinhylvDmXJwUEcUhTfBcCbe6VzJ9avETTbTsMHtAM2CWjpWGvyrAx7v64qN++3+SC
	 iGRNjnE8PKsLztz0cl6smwNus2WYM5BehBXf1R42XyblWF18b68Crj0geJ64lppTqg2S/
	 DTtwppu7trmCJNT7RKEeJJNg8MLN2t2DK4yD3L0tJI2kGebJ38ki1iKym23yPkfBXN7HA
	 LIM3QS9i3GlQdUkbcmRS7DG485paFZyA5M4XqabNsOCQ+FImrWeAZbCzR+ejHXGciLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
	b=FbYm5eLRzhVGvqb5mqqWCTiwkOTJcpLxKnGENQJ25oAmHzsdxZhMUzLbD7/9zCC8+j2z
	 WJGBbmYiT7+Nrq76KC1JN3iVtR/2u+aKbElgsynnUUZV3bZr9GeMonOIDY0Pk3Rr4LpuM
	 gsWLlWs7a+RYRtxvr9mnmq0voWSIGbHaeCl1+RPSYf+pQLVDAUritnGpVGMHn7Ahrmm3l
	 Ctui/CS3z/FDrPlsQzMUJADhnOwPzsy22l823rYgovus0jhGuhE8ROOpb6lZ9PpuY1loI
	 i59PVuyPfI8rjvq1/YucNaxmPd810dSZDEmzDzHInbnv+caEH+PW3c+4hQXnVObRh6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59842606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 22:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59842606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIancjhG
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5803c3f1be4so116568b6e.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:23:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632628; cv=none;
        d=google.com; s=arc-20260327;
        b=VQ2j5YdLhf/YLJ2JMIEO1txmmfq4Qsm9sPZzpEzP10WLR6vxiYZiK48QpfPaaXfx7W
         HPWAS6qjB0fi9ESMALPw9sJ2v/Xq/iQvzRBmHwYt/AhWUVVxOYIf3a7RNrxp6dFwPHnw
         Hrf6g6M/h2CB+/s6cptHokRkztkvgpJEXDcJ4JnKkm/lYae97qsLgi3hC+5eqFSTXBjU
         FYqcKu9eR1w6ZMPqn85yiKxyxqGPfl820scm+DeqQ1AVZVUoM79TaEtw05YWm6x0lyYD
         +8e0p2bYjOu5J57ImSLN9nL1cS3vKXavQ57SQwC4h/i5R9rXXB8FPc7Arv4+sWRVuGNb
         m8Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        fh=o+oyz6yhyU6pYklsRST41V4wRNoQincZdQoUdG3bgTk=;
        b=UizWkygor0VHyfpW7vE1Z86+Amf9aMQN/crtKnFWlthtJlbiQpwMqVREyktWCdcFuY
         NArrMU1fAT6XVyWDYs49i9pbLP/FfXllQZZFdv7wZa81GMndB94EGtwJqz9eSY6XfztZ
         /AW8EkCCDouO18qzPliWTM52BAXht9/7FEgkHu51EUKlas+0VT/ZRDXpdyU0HZIT8jMV
         p4yntjr9i0FPrkwlbP0eBDPsqCx2dDI2fnTp7ZX9rpRqaMTRBbVVaAMFVN2vF4Tn4x6g
         QMm6HATSh05Cn6pdLQCXoAGFvKxUHh1gHmEYBICKb7ExL0TBXTH8vj5jqEXPS+roADhp
         edbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632628; x=1798237428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=EIancjhGuMknDa1AtPwtpNJs6IIHPvN+TyIqIqc6X1ab3PGajPj8au5ZBEPmA6Y//p
         U7rY1iIDxMIaGQooxEeWePAYtR4R6B35b2nbpC5OG7txk6uRWHvl9yyEgfxub0TNiI4q
         Yds06f0zcuO6W4JYoYe6da4FUvn4DWP52w9eOc4G+B/cTtqOH9YkgCpjBi9Ka45//NF+
         lUHO3ELjwsZQtYpT2LQ0fm+xgmqxCGL5Cj3VAS7mbpfDgZALt0mB5gYnFrfkeBF5C9FC
         0CY2nm7NsnDZ4PoNK/l0U6I77/3O2oDCi0iofgBuhwjE5JSSVlHlyKsTM5Nwrqq39Nml
         an7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632628; x=1798237428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=93sXD/9UexTN/3UAfkNz8AS27IBuqV47gl4Ra0VCahY=;
        b=RLYfTHxoaDT7U4xc4G73DL9yNLDjqqG0xhbcT3iJkSuYEFc1oHdRs1GruFGH5WyQnC
         lq92PLgQ8KtUII3ZTA4+A1Djw/RKx1Vzg9PCgdurOK0JdZSebF+GEKLn8Ri6rZn16wZM
         4iqrD2TL6ABFCFZN4f/JXOb/z0quVYMsGZl4lRyKO6DVGet9Q8w9/gW6lJIn60MvU85X
         TXTVgs7wY+UJ7wwRZ2lWhfbvVmSKIhDi7uHrOP8pRl+nmniZfd7Ua7wKjGTA5PgTtJD5
         gfdfj35j8FfbKf+Fh85NTYmDzXP1qa0xvIBdwUoZbZcwyuWAcHPXdN511Pyworeudyd1
         K/iQ==
X-Forwarded-Encrypted: i=1; AL+hErGotnrwz3cJcyfQomYAjmj2yqcTFtDXgjRervdx9lfneR5iu6P5C6zffxhhHvKbnp4hvpkJ/uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+CqgJCo04WZKXrXIGDWg1zKGZzy2BS59t2ygeQ3cbVOuFL2zF
	wRUyxznpl1CKD2z7zEfY0v25jv9FzhKgcfnUC3hLGb6Be8/pws6zMU0c6O7Bq955DMiibVFO9KO
	ZRYnnZKwm0+AYqSkWwFgva+W883c64EQ=
X-Gm-Gg: AZFdTZeDsvkBnMMSe20hl9uvh3wmmDjD++8y87+pwTsKvU4b82vimfy+hG4PLE8c7p4
	T/w8J/9HqocLx7z1lmXH3zIF2rnPCWnEJHcIJh4r0ADazqZ7xEhw1GNOyGvztnaUFtoJGwJxw/N
	BAuXy7VA9zbADjbvchO3r2u6kn4NSJigfsUiaSpkqcVV3e5qgeQWO/4YKDbdjvZztUxSQCPjR7H
	DAVZNvEtgfF/29x25LuaFE4lkmUV9n3S2WLV8cocmoXoG1iTUEsVqoCc0G7oGMpz7ld8i1C3ghd
	zfr8cBNbkVeSeimp4dGQKMb8Afj9stC4VLKSnWhoauVqBrhxAdv3H9WH4MeM7Zqi+XpQ5/zwhU6
	lQtD9uPT7YfatJSxsnbI/jHGJW+MP+XIagbQYkNIv1BZKMrAIeaC9OUmOCFi9lnVx/KF58lS3nQ
	==
X-Received: by 2002:a05:6808:150f:b0:572:f9ab:c2c5 with SMTP id
 5614622812f47-585420ac9cemr160806b6e.4.1797632628266; Fri, 18 Dec 2026
 14:23:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
In-Reply-To: <3efb2871a376d60ec63c32be052480a9e7d32b2c.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:23:36 -0300
X-Gm-Features: Aa3M54romznDVAcA7ckhk6EzVvoM86uPJimPuYBOLCfn4CkNI9n1JCY1xiezc4k
Message-ID: <CAGSyskUPcTCFvw4KbCNC75pgopoR1X2FfmgjMvsON0Wzm=WXPQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/4] netconsole: show the console of a target
 in configfs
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
> The console of a target is called netcons_<index>. One needs to know the
> index to find the target in /proc/consoles, or to set the loglevel of
> its console once the per-console loglevel series [0] gives each console
> a directory in /sys/class/console.
>
> Let's a read-only console_name attribute to each target, which shows the
> name as /proc/consoles does:
>
>     # cat /sys/kernel/config/netconsole/target_beta/console_name
>     netcons_1
>
> The name is chosen when the target is created and stays the same for
> as long as the target exists, so it can be read before the target is
> enabled.
>
> Link: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.=
1764272407.git.chris@chrisdown.name [0]
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
