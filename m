Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751541;
	b=uMY1Vo708yAdiYRxXTwjS8w2ByKakzdnsJLMMmhfEcN76QE3C3q8xcuovntjSv6NdJ8v
	 WsmWPKqQsftF2M7Ojt0Fkx8L+47sNiEn9McpkuYEEREtYRcjfd8rmhwzGt7x5m926dFNM
	 ZW7OVsTGl7UkxDp7jgv0IeYJE6na7vy2jcu2AQXjE1byzmozSAiH49ydSj3lfh+sHK0Y1
	 Vst1bh45N07PQEpwceVNMl4Gtypi7CBPXQl1cxZ/ScLqNIMK+1JlF//oknz/0QlCOr2KL
	 sVeFR+c/Fh7B9xvqTMg20OjILL3dlLrOdznLfQj/R+lE1uzIPByc6OpkY9CgG9bYPBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
	b=3ePppeZDuiPaBgp5SybX4q21D3etHSc17NUIWlZLflQGm3KHe+ps8lY2sObaBR/RwLky
	 gOIW4Y7ddCvv8V1kbmjIMI190V8pdQZKxIpOfykmEYkW++kL71fPInWeqRltRVGckSQ9O
	 5ggiIGIhZUkdGxp8nUICim7aLGU1xR8H4nEB14/Vge9CVnyWjCMcqz7b2UxVIjmNxJk3G
	 dSBtXj2I1X/A/Bspg4c3RXvSTqyljDiUyZWjyTGsqQ7k0zhP+l3F7zyYUR09ND1KPZbO/
	 j3vfHIzoQ1SktB/r6VW7WuX3qWAeNnWRQ3d7ZtObELn8xdT1x19pVkRreipyEOnoIVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F82C606A32F
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 07:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F82C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681d5b5b981so525424d50.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 23:25:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751540; cv=none;
        d=google.com; s=arc-20260327;
        b=Zwdg+YfuH6E73v/9b72zQ3D+45xtHya/zzciSriSYRKAIRUpma7auQK3r7Hb+viqEP
         OyCWfQnehvoR2MAINS+huQWA8AIkJaUpfUc/WSAUrIJZVbwaToRAqkA+RJh3tg2IcOZo
         DFcKrmMz4+qsO/WGEM8Z6YnAp2LMFa+lJOIapjYBIpYhaZ3OfWHitMnubxp2PUBz2OkK
         vWvsoJJALjKPj/EzvgBsvh+EEDbr+fsJ5QM/5lNauHqGc+SMw5ZPlZhUtsmHcvcN2GQh
         WF26npqKKYlwjuL5xMxeD4ujRh64V3doFJpOoy3L5UDZMt2JotZXdDIgJjdY/pl/phmz
         tNow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        fh=XoF3CCPQlS5foITHU43TOrczWCIBcWQ9P+/z5B213f0=;
        b=B9HOiSKHDU3vX+jOywLb1Yx+ST6NIfdNR44NCFR5rwraRGpTvdKvf9rHOr4qjdXzSG
         ifx217KpWZotbTFMUv5raRmczTIg5hCDmM90xjIbOwnU2o5KO6M2iV3igiJddZYZbIO7
         Bw6PUgrMDt5cxxWyIM6x2SLADdH8C+hqdNQ2rCFENNPm3V1SOVMwrXOTqzNHOLYIySqJ
         LF9AF9wehnGFANVDR0nftHNhx7wH9RtA/WlOT5HUEJVDPnPosL3mopiUmwZ+1JsFP7mB
         Vt9STaQCcG1KKpsaHa7R+qqjb553AeDKOi9b0/V7A6YKB5lBUOOaLY1/abLd4vG+i16O
         hVHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751540; x=1798356340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=hop9iWqbvxSy8aAT5S3HSpYtEhEqPHrHsjo3LqZMxxT5qSw9OjPLDs5T+Uya1SVnBw
         U6RjVhUPAOzvyvcVWAqn+nd/wuiQs28Qf2QZzkdMfDeQFbz8en7pn5uxdhvQgRuCEpcE
         mbqmVYIqQ19APdxbiGIgy181VjKq/BSynLhjRAadFW+d4rkPRzP4z20GzXPDmUr2P1li
         9K6JMrc3olUGnxbC0M/eqnGzD9zyI1HnaMTSvgs8zXITgFAOaDbf+2mI0CIVjODk7Lvl
         UzKIJW6ygJ5uPBMu4uRQN7hE/lGWSkk5BOgAvLD4hzi1l2FaNtr50W+ms5Ci6myca30q
         DJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751540; x=1798356340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=kgfg3Zcl9MjTr5uqxsAYR3l/agbTWQeFyuOM1owp1WUPLeElotXiz7LM8NM+PG6DqN
         IowSsD4IZYpjxUxlbX1vZh+GIFz6sPGKL8iuxmcVEVZqrRfi5EVm12xzIJ2zPjhRld5T
         7eH0qfbvW+WXVyVD8pLh5cbJuaEawe7mQBq5bjbJ5xwKaPqs50svTG2uK/5WAmDFEyIi
         aAgJOpVtDIGquTPnUYGSnzT337WTxxUT09Kp3VlDwlmYvBFwAAwF4CPzR1Gkjw/F9bWf
         mf5hl1uUxZUn7SVMKnxMQB52LDnvxNoaOqgRrkG4MEXKSGEcAb16CidyqPDbnrnjDnZG
         tNhA==
X-Forwarded-Encrypted: i=1; AL+hErFnOYxRMtZHsJVXIpAm1eTC46TGNraPfn6ng1lvFRnwvPYu2lioNvmNe7pxyJAklTPhK+BneFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYpiSvg5A290QBaaCWdbjFySxiHmu4etewqMnIPWYnUuD/+dBQ
	O+vtBgFCz1dcTPxGrJvQ9qz8CYc+zos9O4hPkLmok1gpB3SDf6FUPXbxeKp6hOKWDCjXjOW1i7c
	xU4KjmnsXDJMobM2sQg/3KkMivoR+UIg=
X-Gm-Gg: AZFdTZd4Rs33afqDNqtsp1Zv1dz98e4bXSjkwCaUPPWZA1QjoKt+jVyFOs4GjnbOdDq
	hDOtw/cQl30bdTUzPu7+s3cXNvaMk0Gqevv4INv4ccHF9jMhZPQmIgCCA+YrXTQ0DJhyNnwbXLp
	CDmdEbgFthQ3n7aVA9yyA/KuGLbI6OWw+B/u+dj79UssssT0Tp7rUvcfULRw5vKJstcEszloK9T
	Ui93dIHClCbMCoAOLrDst9FibiFFn04yBj1h/9feIfjw08rHWDV50FgsPekOUdVSgf31zAcyjS6
	qDqWjFlL0w4eWj2cEYQ2gnaPrhOJoePkXT99VvoQdvYYOzrZFcyHvJVwdXcWXUPLcc0AeGn2BT1
	sX9iDVub42ipH0KvHdqFXztZxhq3OR6+ND1k6F98OQgulrPu+YAZroxtTaJA=
X-Received: by 2002:a05:690c:79c:b0:8b1:2db3:b845 with SMTP id
 00721157ae682-8b8e4d863famr11272187b3.14.1797751540475; Sat, 19 Dec 2026
 23:25:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
 <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
In-Reply-To: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:29 +0800
X-Gm-Features: Aa3M54rmnZ8yFHf0nFYhCAv2u55WZZbQCcyGSllp90Z2hIPcHkc0ZdWr33TwLnU
Message-ID: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
