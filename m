Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409450;
	b=14pFC/orwv9XBSCxXCCXCab9TIvuOwUiaR7MhEcT1GavgRNDBXVorWnlohwzfWw5uT5f
	 LYRaRxLiYpwJq6HDy1KmbTKik8glZ8OHQ6T8HbwJTdY3upXsroKfvPQcgE38UGz3j/QMy
	 pQSSLWqSFnlCz0bSOxUTzLz4tx/t97aX+qYCeDOli31xs4Xp7J2ki5PEx9YsXSryw6fof
	 n/8bCcjaZNwNIAkmK9cYO4DddxaICBjva3O97Q/S+Ekugb/uOUduukPTpHbZ8T4I/8Jc0
	 UcKlxo+aHEQV5axuCt+bUjoHLZpETJqgANt903NrJriFBvjOTN0yhYARDHd8HKgowKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
	b=3ztl1JajFx0KeJ3Lf1Hno4RSqA6ts72skduIFsZ20SAWyn43kQe9kEIQQD622uh/c9xc
	 Dh7xjniWQwRMUSIoc5FORrTFLIiKOEm5OCsz4823LjxCwM/XgpbVylhXTgbLH92kLVgez
	 8dqQQk1Pdc2xn/DIQtN3FqjxWmdYdpP16rKy239QMRX23F08uGfwlchj0vvQvMSOsDl2k
	 +U5tzVRS2067ZNzJxXJeDuq0/rl2emVrnj0EFfNsuj1+MPyjjP1K/4ybnnDG4SrAs3vf1
	 XIb1fCNFl1b/CbeyiKjfLaNyVRavmyCeyV+CPzjrdQ2gKF/+2vyNkbZl6Ewy/zZcAAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47D2606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so8404175e9.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797409448; x=1798014248; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=EPLJLMl6IeNs1KugUKv4A5uszgQhydAyUYxK7t84U0ciC+ttpj5ewlw8kEksO/3vAi
         wkb8+fL0pBHoCBe0+/I+jgUk0SAwp32MBLXoB3rCelzCDmU4BHiw+TXy7y1EcIBVwsp3
         SDFgHy7ZK3QONtUKwaJV7TqXrdYfIIX8nsYwk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409448; x=1798014248;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=t8saOGF0MUQuactFEmTnE2ToAoBOAQqrFD0Y0UzBYK78VsJqIxekL5tHM4JtGxTSMn
         tkT6fa4xz1+/+kFJpJYyyXJuxrDOWqBwQ0sLan6+ZCznPK+zrFIVy9unHfizxMdAWA2T
         4XqqGn5HiiopBqUy4PZW11QyYQd8Fdfu5GIo87h1wbot6AeJLmzCtvFvxsxxbQm7LBan
         PHbBWBnsqz0ZHISq7ExNlfBaxuR6ZFDG/IB9+U0XRCrCOu5zpjYcHzk0OoPSQ52qpeTa
         ppC1hbjErNxK+GlZVgIV8YhOOek1WMg72QMFra3h0TRa0SZJEplQMX4HqGJIy8nDp3VU
         T2fQ==
X-Forwarded-Encrypted: i=1; AL+hErH2I1RnssbwrEB4kGogWFCGfHU13TyFBamoy4NqA2d6zKX0DCjw8W66g8/kNiK7nCtom2k8v9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvjA/bukyurzwHURDPKcRjQ4wpjrqLM0oCVp04XXaW4jNPYFJF
	fkJc6DAMKCFHsMxFnP24p7UYcAhsTYvZ1lmOXdhcHEf/7+feoGOiKP2yVOPak3p8QHA=
X-Gm-Gg: AZFdTZeXYZTQ04nnJ9ZPueygW2aQyWkeCvz8y0wC+UyUZxKe31jCMDB1VH3tJSRKG06
	BrfAtjEHLggqMdGmVYF3nrwqqTzxNz9BILrn5G3NYCftLwh2Y8e5jjfjQnNRlSZvugIetr3cl7R
	tP3BnObLecLb4BV5IawYWJYsoWOePP0fAWNPIBC3UW9WOe0prCzHcRdpTafKVtFFqAfpl7cymGV
	jeMxqCrZ2D/TU0cQ9fSm+RmHQkS1GMrc4vbAjfnnEjgrwtvLYIa6oSZHugsuVLG0ZqTXI+qEN0o
	rw8qZ9wdckaa0EeB9Yilvgxc7sM3h/bdQlx2Kx1xT5SbO+ciCMatH4XRrHpNh8GsWeAeUhZw2eq
	a9KsJc3rMZTgu21FaL09bOh5hpKZuQYQ/lEIBCfZ51HujgwoMmNVda3wPKcTbBOdA4XgU4hiNb6
	vWnk5sJCiw8yg/EmXWDgtV5NHcxkgLySvb/++buBhZHm7AgYkm8XytjhH43TbavmqQKjcEdUiFe
	FSb5lew4HEY5RVAAfrQWzOeLiARlIvTWyg9Xg1WE6tM5LQUJmJN73z7cP4s6TIZbdogutbTTVA5
	LpQPEQIQH+ExrHV2dW3YEapChhiN8zHezt0072qXPNW+k8C60tqpNlauXc+UbPX59moofOIvMbB
	JAArqa7by89aE7pBWml4zcdCy9VPQEVYbNVGRwMFviz5Gu0aKZ6pCu96it9AriTRlb7di8fwgM9
	BuE0LANaY1Lzx+xjEIs6mcoNH1IIYWbsfuG+UO55ji84YkVvHYUpLncuwTzqDOWvrbM1fbL9Y4C
	DBAwjKlEJPMfQWU97byS9BJsMvtb24Tlwg7Ezc4fSSYmZzQyWifwj3qAXjV6tynVA==
X-Received: by 2002:a05:600d:6510:10b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd971ebe94mr952085e9.20.1797409447976;
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm120624535e9.13.2026.12.16.00.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Date: Wed, 16 Dec 2026 08:24:04 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
Message-ID: <ayJKpBwWfTEwUjnf@chrisdown.name>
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
>> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>> -		 name);
>
>Is this a potential ABI breakage?

Not really, since netcons_<name> only came in with 0d97bae9abbe
("netconsole: register one console per target"), which is in net-next and
hasn't been in a release yet. In every release so far the console has been
netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
changed that. So as long as this lands in the same release as 0d97bae9abbe,
users go straight from netcon0 to netcons_<index>.

There's also not much that could depend on the name. netconsole's consoles
are enabled without any console= matching logic and they have no tty behind
them, so this only really shows up in:

1. /proc/consoles
2. the "console [...] enabled" message
3. the name of the printer thread

The first thing to use it as a key would be /sys/class/console from my
per-console loglevel series (which (unfortunately!) isn't merged), so now
is the time rather than later.

Thanks!

Chris
