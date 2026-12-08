Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=P0Siw3buUt9vmQikiItCsNX+dAl666nBZSD62bqjGvr38fsyLQiVF8HNE6DpJB5JCaaC
	 UrGCfdfRVu/qdQ4AavoSRJHbcCmtqVGINCKTYqZQJ1y29qR0YpInJKOuL/EuX5WZWGoo0
	 zTG/nnDUxBeypdXY+dr3Qrns36D7h3lVGHkEffU+fzjVpunnipy1bNCjgYwTGHoOdd7uG
	 evBmnpD7BIkYfhKrvIJGvFfgkTr65Bgi7PaqUINZqL8LTXxz0kO8t1tkmbZrPrCuDbzvA
	 jqKMKZTfRisRqOEFkVmx46qItK8lh32ctHBweI6mliB2LWQGu2fNCd/NSNO5Rye/KqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=QOqKgeunEF92eg8BXJxMISH9AVbGfNrJmoTxpJmwpaquRirn60sG81diIWy0TsWfH5/X
	 xRByrsmgSFHvjSqj+7j4dUCh//H+XOYBLjmHWvbmxCygEjHeFVo0wjU+QXwwQil1MSMIW
	 PnQA3oMdiFs8z2kv4gWGMspzbxCqM7goiI5X7X+iq3aDj3XPmrg9mdJMQg9RzkOu0U3DA
	 ub/q3PefWNX+epKeQSuEueDbTaxJ17YwmroA0OsafWb8LMMn/WtxxViQ3WiUcN20eJCg/
	 jVPu8hbdqOdmLwq6HXSdR77pYL9PNGdhSX4PhN/avRCaYuDoR4x5t/bu5WGl4m3qRew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC63606A69B
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC63606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c54f99933e8so439197266b.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=JRJFeIXDmSNMyd3vdaveJrufCZhmHTgFZEZen6crYMx3TJhGXjytmQ4E4NXwmSsBh7
         +rJWrdq3Nc1I5lULa1AxafPW4B1LpbTw9ja1Q28kV6Zvpx/XSUJ+wu0AFQfhalVoadbI
         CzYQKKuRFhI8sLfPj5yxVFmsPvMZAg/BI/lYsa5MNYmLCSVddC9mjoM8la6/MibOOITJ
         /QQ4hBZNgLePS/GclZtPXJU8y7bKW08vwrzV7/Y8AQJC3hfqmRZuoEh9BUzhzCb1WWX/
         L01PK0YeTOjDAH+llV1bw6R/KU9NsXM1NW1WHMpmS+Vwkbn/SD0gkG29gAx4qNfQ3afL
         +YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=K68uztiVr+mz0/Rl1+3OUkcNxn+NX26yIiA+z6qrVdVYcNmruhRhDcbFKkwzZ3FJLg
         2se/NPEWKA4J964b3ucZ+4Y9qq8W4Udf3Yjou2WskM4UaZikYUP4e3QwCEvgCJ5wmtMd
         xAPkcO5l3YACtlGishTeSUqILRpZvNMJgII4vjjjiqj3GLBBywIBbQKboCE+eaC9ocig
         p6jtzlc9MK9V193LbDWlYCDoyhhx2ZUUf0WZej8EBGLrVjh5ilK+gLPueVX0hOWjOF2O
         OzRquJAJhYqj2rrS23jKzB54ZCFLeDmOiZ98BK7IxHEfbWhRknNuBCOnZ5KnKWcIlyLO
         7+vw==
X-Forwarded-Encrypted: i=1; AL+hErFJMhp9PhtJragNjcxquDNHI0C3KEwo5SrIon+c4iZeUa4OBGm7wEGgVZH8ZAakceMUeyAI71s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DFnUh09a7H+GvN8ZfMZvezaTo0peeIvEMmkwhH4sByjGcC5Ro
	pAzq4HpVLNSP7Qpmn/YT+FJF1xVse/o91Dj3ae8fJcVdk55yZaic5mGJZREs//q8b3ipf59kZd4
	P2ozM9egnpQ==
X-Gm-Gg: AZFdTZdXl3yUcve9IbkbmvBzpsrE2yHdV8+dT4UXKu/SmrU+TlF93cVuFcJOG1Gm8GJ
	De7f32fUPSRcdbrlK4jSgfO1eRxQrVcy80zUYVAbwSAJxMtaTrdCrL67ore9YEZ+Fe/97paOdXE
	wI9N/lpN0y5EeJgGTQoMqh2cXi93519uylA8vpfWJBHlLnV4rwVVStwqAygyENwxgdvqB5cfCNK
	0EtHsn1+4ghv2utMdCMf80j7pUIi3Z7PmVoSCs7A3oVy3vZ7goXwA194H8bKFVuuYJtjyoUC85o
	eEOiYQ+Y+7o0RMN2tQHEXc9JNkMTkAmX5RI+okB+lTXIZexgKG7Q7dxX1Cz0QIbUK/DKaeQ9jzZ
	PvHkPn4RLG8yELMSxQSwYzujgyFDdxjjg5JU32eKHXsQNsZKZrfp7X6ihjIhx4HNg7FgOQay3Rc
	BrAYDtqdOA7N+4yZfIdhOBxROx0XAo8cxG1LfGUIMQq7+Fcb2xpK7QOuLl9n0zCsujuKUlgqdGR
	koofqpioqQxAHa2s5eGxn3BI4mntGRAHOkg0LS7/C8Rlqy4oacFlOT3/GNwr/GTGNNDC7Vw7rPV
	qKQnI8i26a6558Fu5tA3kYWWv7nDTWg+edqRRLLB43kZpao6XA0FoZGdnSl7IwXNmIpPt8g=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
