Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798018672;
	b=j6P0xgBGXZscMBW9ZHqUf0hKo5aaxILoU45oLUO0JebesT6OQxcwwVjxNeXprWKQkX6x
	 BVE2yt9/Q0obpGlJ5x4B1Ch5QM5ocai8jkL+0h6b3oVnOlyVVy9JcebYGDZS8SI9uOfv3
	 tXz9AkPuLju2Z3TuBy1PbLU4Q0MtUYBzdkfCTlAEEH8NaBl18wXFqc5gCh3OPEjrBU1qi
	 8/s73Lne5hW1Oflf09wVpkXZzYAwoSUKC1DBbtLZPtOjHJaezwUc5W2DlV0NdYt7E8ssi
	 tILr+T7jEAY8lIskuDYTGGOQqPAX5IEBZ7Fqi4Z//9LSINsFPO0yopgj2aIT8EMUxJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=2VJLnStQOfrpunkD29XWeQa8Rv7evjyALC12bLsgp+A=;
	b=NbnMUclEzYTkVOYnFdUhucxTeBqZui6rsXg096MR+8SMPQbtuFqkyKLzXtPoXqzFG+AW
	 QInNkcZ1rvkFgLnq1B9Vo1CRYT0pw0Kr1ceB/lGNQCAblGXopgOWEZm2yTHMvSqkcDKsX
	 kJCs0N2lPT+NeRS/FmYt9S4+kyzOD7idYyyYSxeGZ9KwdSvmZ42ww36CvVqKmv6f06QDO
	 AMBpFNo4JBX1Dyso5ju7dqpVuDQFR75ECcUOXPkdjBNwwVY2wFZO6N+548ilZntSSNd5/
	 1e7zfhyDacAXJeirTOSmcmEo4OLuPBc2GyFfxJH6Y9eCrQC7dgzm3EdU4K6CkTUdizA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fQJ19BSx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2C7606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=fQJ19BSx
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681ead3b7d8so1557769d50.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 01:37:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798018671; cv=none;
        d=google.com; s=arc-20260327;
        b=Bmlq7VsCPhRLjNUuAjVof96LwDaCN5OSlMLvE8Jw7b9Tmo+gDbKTEZpp2D/y6VsBAx
         mo6XHQwQg2Fl4Or5UnCFxUbu4nmeTOqLJHe0pnuF141zd0hKdIyG+dl53jnaITHLi1ha
         HlWjoRosOIitOQpSftjaBUx+rA/1gZ3AMjpr4Lhh5PdAs/de7JGNLlw5CsyFzYzgAVOb
         LOP9mURJPlW7H2366ZvhSwdASB8Q5GXdScYPNQRhtTnQp5wCvCLNiIByRJSnBpMCtgbW
         aYqyMcLD9Kg4vS73BBqZDDnS7fnq+xfKphS+R6yCewnp82i+IJWFhQPl8iOUNgHuY4Su
         YFzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=2VJLnStQOfrpunkD29XWeQa8Rv7evjyALC12bLsgp+A=;
        fh=jAYb5m/PXa71aR9s1DF2jR7z+C5qOF3N5kw4g61SeLY=;
        b=p0sgwNM5oA0V1VvVdeXAXUg+mI9QftphRT1NEh2zkQMplvPgSNKyjCqywQWHpyJagh
         RIY2kgXofkjXYG0ZZuoAF6K4nYcUcWJNxFKqtXsVSnef3zKJJCGtqNtsavmwf0vCTxJb
         5/u98iPhaMMwwec9LZbuCLT0lroIzgPnVZtvwSeLref9UZjDXVAda4mSk8X8mm435aEQ
         Q8sNDEO6dCoZXj5VCVxwTOG9YSgKcnzEJf0D2NgVA9xmUW0P6FWtwZYUCPjQf6g+Qom/
         3cGR1qy4WUTqBX+QEw2ERxUzrCwf3xPdEHXOYPqb9IScPdsgGQD/t2UgfZ1xgMbHagwg
         B4jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798018671; x=1798623471; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2VJLnStQOfrpunkD29XWeQa8Rv7evjyALC12bLsgp+A=;
        b=fQJ19BSxWDzcvgUxv4zjipdS4cAXr6VPBjH7/0kkGPUJVB0jdqRw5RUzPtHn96OW9P
         Du5bsOUdmUmfQve7nahka3aG8i/WVyIZw11dRcPZIwewe9Sk3uZs4Rel7fCzn6tC2GOl
         J+oQ9CdxRng2aS4UzcsohTNF9fZu6o+mnxY0U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018671; x=1798623471;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2VJLnStQOfrpunkD29XWeQa8Rv7evjyALC12bLsgp+A=;
        b=ciWY2sf8F5f/jLSgetFT05ZEBCO13+OSGGPDhoD7veWX+0zL2kym4VjLADIbMCG78t
         yIKrFhQ2iDT5q5mUztNgRcx8a5BVahzF9gopZBcLFKzWbYdRe8qiXDlatnwyhWfbObId
         +ocSao4/QnsHRhc+dBLins31jBFAb5QQbnLzWYbZ5KEc3ZmNW1o3U/As8t3lSaScMus2
         tLlnW1KuPkqqjRnvG3nAim5Bn4aWITybXEIRo3kJVxr0Qz/vk/QmIui+4o76Fd6DexcD
         5XydjWxc5Y9KOd864bhYAjjZtE9y4RhsFhTKZRja2yCQ9q3Js0lhe34jRz6acQxld5NL
         j7pw==
X-Gm-Message-State: AB4q+uGytYH/5WNGoOhRE1n6CwGNnOLEAeucBTplMb1nP+QkmfehO4Ob
	ySS7gADciI4orEfOyXW8UwMYrNnvjqsN5BSX3tV95TytXQuf0FbuXcI0a9bArj30dZlaHRCZ4En
	B5Sg4gEvboY0ENSFLH6a74xw+Yr32zWtfGMmrrjoMjg==
X-Gm-Gg: AZFdTZdTU+ItiStzKxqWWHWgHxRCkFiLjsSUqCGcSVqJMtgYNcazVsyuzSktsPklCF/
	PJVumI3YCA1XIZjOprWAm2+5GROyvbnkrCqVkIyWpj+X2jyux+YhGHeRbed7QsYDJEE17pB4R65
	xWDUMPPw/SZz1nWlnKk030Ghgu60d6KLvcO2L5QtR00jnDNve0QxYXik031pQMA3Sgwy3BuxIPr
	mGTyIG2sLQcvOE1ltttHp6fg8Iu7cn1LQkOsXHlbLbuK6VhdAKIgPlLLeEU9zyfdtFs1kBXPujS
	FCRq8mqH64zjvgZEvLI/J6nRS4ihYYcOlGhm7zfo7Y4Z/bNnJMTMHK3yZieLzuHIvWFdH0J/1Js
	yVUSrMk6981yPCXYQFjyeQ51K/nhlq+DTrVsGVnoaTsdzLRnzeqyiyX3y17cHopadA8eIX5q3Db
	xF5Hs0lvp77qIyTB+Lyu2xmCACz3teIsYFtpEaYWeOH8hKEXJaTEW7AsYhrrBP3DKvzL+HfpTH+
	9TmeacI9jn//K4qXjGu4YtuwZHsGtQ02lMTTskbvucumU2FdykMmsIWag==
X-Received: by 2002:a05:690e:1202:b0:682:634:6371 with SMTP id
 956f58d0204a3-6820eb72887mr1704540d50.102.1798018671012; Wed, 23 Dec 2026
 01:37:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 01:37:50 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 01:37:41 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 23 Dec 2026 01:37:10 -0800
In-Reply-To: <179799189637.179043.339179860443463578@kernel.org>
References: <20261218-sched-taprio-txtime-v3-1-ab3d6f3adc4d@certik.com> <179799189637.179043.339179860443463578@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 23 Dec 2026 01:37:49 -0800
X-Gm-Features: Aa3M54qDi90U13PGYSRg2Cw1Tohzh33HT38Sfcw3maZXbAv1s7EjoYLcLAJJihE
Message-ID: <CAFaZ9eofVM6jBvrnVTn+A=oZiwJzkic76s_E1jSPnV9F7aY+Pg@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: taprio: check the usable txtime window
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com, 
	jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	vedang.patel@intel.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 02:11:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Critical] net/sched: taprio: s64 overflow in get_interval_end_time()
>   causes BH lockup

The sum can wrap as described: your base plus a U32_MAX interval is past
S64_MAX. I checked that by reading, since taprio rejects the 48 ns cycle
on my test device. What feeds such a time into the retry loop is the
admin fallback added in v3, and v4 removes it. v4 also rejects a window
whose end is not after its start. The unchecked additions in
get_interval_end_time() are the same without this patch, so I left them
alone here.

> - [High] The new extended-oper-cycle probe in get_packet_txtime()
>   (net/sched/sch_taprio.c, lines 533-570) has no limit on how far ahead...

Agreed. In my test v3 queued a packet about a second ahead, where net
and v4 drop it. I did not measure the delay to later packets. v4 removes
the probe.

> - [Medium] net/sched: taprio: get_packet_txtime() drops extended window
>   for unfit entry

v4 removes the probe this is about. The order in which projected
candidates are considered is unchanged from net. I checked that by
reading, my test did not reproduce the exact skip.

v3 had one more problem that isn't listed: it dropped the
entry->interval limit, so a packet longer than its entry was accepted
when a cycle extension made the window longer. v4 keeps both limits.

pw-bot: cr

Thanks,
Dickson
