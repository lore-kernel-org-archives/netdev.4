Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360051;
	b=upzxz4djwkfa33XNh6BVMYLLLFrSidB8P2wVVZmT7zcVK0G/M4XRquad4uHgFit17QP1
	 RmkqvjmsBrsmxuVZnJCKkWKSrV2JSKk4S9kz2rz9gEgRIzJy0XTQmkboc7sPBW09XhQrw
	 jxCtoBf4caxHH/8IYONxCxeIkPCA0yCrM3IzE+h8ItmdgH+NzDsa8QcaZn7TtknFLlFO/
	 ubEPS354uqkGHuzLIFr9DIo3hbaJBWhCf+WEMTN+rjcWVAbq3+n/eGkFkL1EWJLzD3NFk
	 /9RaYXHiupr8iIntbfyy35p+ePxg7tETQ+HLIMko7hYM5n64ypuWvgAxEDTVWj9hydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
	b=mmFqVUcDA3nOSmI5pVyWK6YgtBGk8vcHXZ3DAExB9LmEu9u1WIn6gz+jd0gVGT5CT45g
	 M9Oz4mSBfXYxfiqYIGN2jbTaXdHDm6ArfDkZgFYMi0FUR7My6gCxXld0oHTJNeXwHEBmL
	 Ej3qGQoBZhraGMFyWHunY/I6tQvLZbgR3eB+f4B+GkGdPqH680N/IVlgXsPHD46ZEWrza
	 4VhQwRV5B+TQPEbPSFgxVh7pmZbpubtEOSqojz9qEEJ9X3j/K6u5U3WYJC/nSbIUlpyYC
	 AFOfLoEl7Ajn4AZsnjHWgUFg3MAYwmxI289Wcr9MLfmoZL/B9NVMbgzQXaiJN+G29ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvdbVVr;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D93606A31F
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvdbVVr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so730782f8f.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360049; x=1797964849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
        b=xjvdbVVrrOuhyqSYzxJ4w5ljsWcCJGnY4mOma/IBakuKo9mw/NrBC4FwB7WkU8BBH6
         56ziA2OJUeeOVn8Xat37xlfUrQ34PhBEBLd8X0sE7FCU9hNA9q9fu4miWE72fhsAypx0
         e6sR5GCCao08TNyIZvCzzNhJ91gHyZrI6YkPPsNrc1TB6J05DwLKHMCmgpHjU58qMBvl
         rG09XN4LVXSw4GASv1jBPMZjiGRhBmBsxaFg02FOscvccJEvBpGUHVhbpwaHxccbLg4Y
         jJOjzCqvWNDNdR8m5KC8FDpo1PAbtDU5CX0+EjwgLlRlG9PaG7nrKOs24xL/iWoBJ6OD
         BZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360049; x=1797964849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
        b=rooO6hG1gqvXs8LPmknfZCP45DKmox752deeaPhYgnU8rN1uJikBXx5jU4vXR1p44N
         HP9vEZhRPeZIj2o+AxSU322i71+ZpVWdjR/+gi4BTX4hbqqXUpRhpQFwpn+SfYjsQikM
         wB51jG9H0EB/S2b8zmRw77XNZy+5kT+oBFzK8w+NfLOqWEYbiaqAkiUvunKDZgu/ZtHp
         9MUVwAzVSy2GjJR6qpdQdcOi2c8KlgH6ySpM4rVildhGBlWuszdb0ADo3ZEWVbSmVCqq
         AgLltTjZ/BV1qugGJd7/OTiWIgkv728Z6PvPQerpgGl4wxGQNP3mWQThqBZaGhBttXdC
         wp2w==
X-Forwarded-Encrypted: i=1; AL+hErF00gJgfJfgfPscCd6uZ0indwXxr5oub3jlx06RyBFuKq8gK+m6aoJEUrwv2KdSbFdliF9Rl7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEbMIwJklP8KY6DGlVbKyfMzkl9N7S/nIk8tVLicm118jxzJu3
	F9mKl0AK3A9uro//3Sk3UbT4go3RwFgv6EipSwy5bXnlPUeO9B6kxtGG
X-Gm-Gg: AZFdTZdullafhZBuRPjBMIFgk4ODIRJJ2OxQMoJ5UDbD3swIDR0cWr51ddIeNTr7C8L
	DaxvgygWCqUl/4dvQ0Z0xoO4+zI/4oIS2cEA4+8y3Y3Xxh4Bkvq/2e2Yx/kGf6bUcMPXXYrZPsx
	IRES1yJ3OvqLYtVZoU9pAwPzCGtMX3Uatozw3FbuO5wFcz7l5TUtlInDrR2AZVQYlYFxwFul6lC
	NNrcOId6q6uWmk0FGn6FoXxPi9t8f2hwyA18GJ/d0R2iw9g2cz/lpiIFJmkQZKgkdco0Y0lqD3F
	otFNzQzZG1hvV1A63p/CSGcvBJFQzoI2kvWdg+D8Y2zKuySXJnYfqpTs6FFZBnqmrvEUXbocVOm
	ccnU9J4496G7zyy3bD4d0QOo1l5cpuL+Kku+/LqSZoxBnsDThng4ouRLAgAADTooSuXbm1N8CGp
	JMfUtd9yT5ZnKjIZaYpIt5UP6Gx4SyeZD61bYjL8fwn/eevyn3a+k9dNVTzQLX46XezWwzF6EdQ
	ho0eAX3MxRKSYH8wrR5fRpQ/R2jMZqbkWOk+E/ff7T4FkP0yPHbvDi5fGrupZs2xeLqYnhuGtf9
	8EzV50hqAw5C0VBXeguvb8WHNE/EK9PJbqWE9kyradG3pUNchxNNtACTV0cDdJV1ng==
X-Received: by 2002:a05:6000:2201:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4ea5d282caemr158776f8f.29.1797360048482;
        Tue, 15 Dec 2026 10:40:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm245080f8f.2.2026.12.15.10.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:40:48 -0800 (PST)
Date: Tue, 15 Dec 2026 18:40:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Conor Dooley <conor.dooley@microchip.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
Message-ID: <20261215184047.700c7496@pumpkin>
In-Reply-To: <a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
	<20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
	<a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:50:20 +0100
Andrew Lunn <andrew@lunn.ch> wrote:

> On Tue, Dec 15, 2026 at 04:01:15PM +0530, Tarun Maddipatla wrote:
> > The driver does not support automatic transmission
> > of IEEE 802.3 pause frames for GEM. Some GEM platforms provide
> > an rx_water_mark register that triggers automatic generation of
> > IEEE 802.3 pause frames when the RX DPRAM fill level crosses
> > the thresholds programmed in rx_water_mark register.  
> 
> In patch #1 you unconditionally enable symmetric pause, yet here you
> say not all devices have the ability to generate pause frames?
> 
> What about acting on received pause frames?

Isn't that sometimes entirely broken because some ethernet switches
propagate received pause frames to their other ports.
If that happens one system sending pause frames can completely stop
transmissions.

But if a switch doesn't propagate them they are pretty pointless.
A switch can send them if it is overloaded, or change the discard point
when it receives them - but that is all unlikely to make a difference.

Pause frames can be useful on a point-to-point link, but not really
otherwise.

David
 
> 
> 	Andrew
> 

