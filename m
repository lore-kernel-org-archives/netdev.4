Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595464;
	b=WqNlXwgMYG+ulQ69+n9ysaXX6FMJdkqEFTX/tOYF/kMGJHzbdFqYBlmK9jZ3/Tkh11nU
	 rw/R3vNCNcfUQdBcJe455497X2yVefwmHQgY33yvecbFIgzha8OsRzWWmZ7DHXhym3hfC
	 TWTCDE9qYXuwYcYcRPI9ua9ZMZp1vslnJEnTuqnk6hzZhsw7szB+yR+0540Pp6MxkOukC
	 8Zlp7ykpnV6hakJ7vT7c6Oc1vzuVD+skCJcnmlCcO+apwLYnZi6V+Ntg4A3RJeMaqfE6O
	 T0qVM/dNbtwU7eBhhV+VqIY1khvIEMWHh+k5RQ2PyIQtSZeMQD6j+xh5hAUZMPOwJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
	b=IBEBOFWEedCecJMEfbX61Hx3D/V8eeeK4j34mn+egUk0NWrHiKLhPeGSb646RO8g+Q/o
	 2Oy0wJV9oiAOQ1agoLiXWHX9IrjsrtLLmbL7MLwzWjgfVC3J5dJgwZGyM4NDKsY13mF7R
	 M4Gr8HtM2a1rtwjH6OEUI6FS4H7/rYKAk5+IGVCAhVcwaZkBrdkgIYOTyB+tpV77tYCYV
	 ioBWtC4yHfb/HTS8CnGsrH8WYJYzDcexrv539UUunlh8mbgEPW9rE2O0/N1qRCrj82pud
	 lSnOluq99VdnDxIhjqPSlFCT5Y4xqaps4ko+2VyjdIGOlZxZoeDNRO5BtiStAYKhyZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D026606A33C
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D026606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wYm3yAGZ
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4c2da74c0so13147487b3.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595463; x=1797200263; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=wYm3yAGZIdArKZbL7VM/CHRkGDgD85pYML8+/dzW1RdgJkCK0SOT90PIwfgE20w6/S
         Xuh2pOIU+Pejq/S3p+uRTGAS0sfYIYl5kztY/QB442tChDE4OVhyD+oo5IlIKCQsDNQr
         ELi6hPDfGyrsUX/WHCh6GwpxcYWoBLEglpXr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595463; x=1797200263;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIDlVoBr8P9Awd7q8hP5g4LxL8/kclPAHBNBic2Stho=;
        b=h9AVYKE7FjH44Bx5OECLcHF/YqZtRSDduTxPvMnTSOSFKby4NvGfVQw9AJqL5ZHNji
         Ha+A0iygLXbiqpjqvXw1MsZeH3N6NKOEKCAeJR2R1JI6DIyhJ0CIDw50y1aZe+5I3Vll
         i/l764+8ByDZVB9bUT95E/OzPfiJlpjOVfIlRQx8Ly6+U7muCUeIQZXEG8q30oqaDEf+
         XrlgpYMMeCL/6Xv+FvcVh0Lco+EsWYxWhFnskypUgfiHEVkvgUMoVNPfgDlF9Sz+6kT7
         bhMKjdCtVyKwVP4mRdXtvfBMWR2E/PnMiq4/kfsFMwnE3zffOYEtFMRAJs43WURj5Jpn
         OSFQ==
X-Forwarded-Encrypted: i=1; AL+hErE9KttyUeOQPFDvPvc9gvZOaYfXqL40HZNUgqN9B9nKsxKCmHYFiH6YjqAJlLe/36zud9357kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/FM5hOCsRq+p8arjyXc1HG4ykwUHgHPgFbjlVdYFHOVoDJoi2
	r/2/O7gVAD7dgefGBW6JFVYG1CvIjgXL7g4t4Jj7SmyE2XOeG4vzqllWTsYMcFUeXYo=
X-Gm-Gg: AZFdTZdmOkwv3bLkgT7/c6vuZIy5Z0oja9WGRw8kMsFYiwgvV7eQcukacfyKFlsHVzV
	52Ftc461or0ZzRF2dk4jRsxzIffMeHLWi0xNevuBu1b/+AWqDe8TDwr5XfiAjHhjqlH8YGF3S4I
	4KkAkOOPIka9wiH95DpT4y7B67ncMYk24GVj/YOfyLvNvavuzb4rfMlsQenN9mB3RfGtVQlQh0Y
	tEZduBT0P5n3NCY737dtHTBZF5COXyEbySwmhLPLMqH8AlEjjtOS3cF8xH907YgeCiv0cY1j/++
	qZOFLFTIPfzEekgd1y/hejSQT3OqiaJ99vMYSDdldWyoJFx6ROqhXXLUmo6P5nCeEEKeLtMpq8z
	7fd77VkHxbkoGKC9t5C+Aw/3HoIFTGirqX8Kb3oK0TcEXONDEb3cNZbxeJCQDvrVeG6t6OmKP+H
	jnyKMnzfQArycvNifD5shJ5CzCR1j296OisLpZQ+0WsxXfEZyvUkKbgTh8823soRSr4+nmi9ndo
	rPCtJ/EmXqp8bQ+SDYb9SGst2ns9ui4eUvW9FQzPfP5bLkFSnB3cRNEKqZTmud7RYclDZXWTwCh
	L2RB/umb9wbgac1R5elHP6Q4shErYUvCwiNKdHUJEFQ9W8/wQKxy0M9IWowXrEZb9eLz/hJCQdc
	s9GD4ysFXQFLXuVCaBHEFfLOaRBioHmJsXDqFxDCuhUHePOh8B1gaz57DC2lkBoc65jZ6ggl5vp
	v0oRRzSi7oYmoHPS7Iln7Behoj3rbHJJ621m9GRW9YgC4laa+v8rjtyr5WmarB78LTRLRzaWQSR
	ahhU3aSwayOhUYfO0W3N14=
X-Received: by 2002:a05:690c:c253:b0:8b3:2af9:11f9 with SMTP id 00721157ae682-8b660661e24mr31672437b3.26.1796595463219;
        Sun, 06 Dec 2026 14:17:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37532787b3.1.2026.12.06.14.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:41 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a unique
	name
In-Reply-To: <axMmKtBfzEW00KSR@ashevche-desk.local>
References: <cover.1796410817.git.chris@chrisdown.name>
	<17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
	<axMmKtBfzEW00KSR@ashevche-desk.local>
Message-ID: <axXfBJnlDDxHsGit@chrisdown.name>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andy,

Andy Shevchenko writes:
>Convert them to Link tags in a form of Link: $URL [0] and so on...
>With that, drop the blank line.

Sure, will do in v2.

>You should decide consistently which style (network or usual) of multi-line
>comment should this driver use.

Most of the multi-line comments in netconsole.c use the networking style,
including the one just above in make_netconsole_target(), so I went with
that for the new ones. The ones with /* on its own line are mostly older
headers above functions and sections, like the group operations one, and
I'd rather not convert them as part of a fix.

>Would __must_hold() also help compiler to catch some problematic cases at
>compile-time?

Only with context analysis, which netconsole isn't built with, right? Let
me know if I'm mistaken though.

Otherwise __must_hold() looks like it will expand to nothing, and turning
it on for netconsole would also need dynamic_netconsole_mutex_lock() and
friends to be annotated. So I think that's better done for the whole driver
separately than for this one helper. For now I'll keep the lockdep asserts
unless you object.

Thanks!

Chris
