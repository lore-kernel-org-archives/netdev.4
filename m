Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736516;
	b=HLdaJfZBJRLYHU2CsClHkXsuQ4PWymGcT3+k+fYMvy0p/7xgUxXpIG7Q3JgJ3EGe49C8
	 ivc4YhV7JeScyeHum9+d5O+ounQ47F0ynHqZBKXOekGPEMjSR5sDFG7BbNf2TLW2XwBWc
	 yvxd3Zi1Y/De2Pm7RbZ6KDmdk86+rAMEW55IYXhCMv3qn9uWr4c3/ebnpm+fVgMpUQP5s
	 S8rDdmC42MC/5bqOWZTVWPOMa1xdC3UMi0Q1O0brrMf9xlmIEjNorNciRUtvmIBOD+37V
	 ioZgd8gEqKoqA6VMHkBriFjM9p7raCccsSBBNhvbBQdktPyeJi8h0hvKvVBqlGedHlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
	b=FfB/Q+LLlsV8bqniT+Dh1VxcJB8kas9Xbe+fM1grqSRTzyCch6WpFJpZ3OS1RDPjfmNy
	 3zQ0kAD+1lVLNdY6fvTC4QAjhP3QwRKgPDKBp7XNeMd1RzoopX5j/WYwaxROhX4YFFvvj
	 89ipV510vP0IVx8e/hXvlwA7rILVHqpq51w+SDxWULHPRFokP8gPriw4EIqiqJzcGD/js
	 GcK5T87JJKfE2qezkISs74vVX6b8FiJuZ8ePUpof1zLFJt1jqdCvPcYsy8YcmRQ36+Gyh
	 oUvjWHUHu9koDPK1qvt8BrIvWZjeEaU4/yMUPIAemIdqgLg9pzp3aNFIWvHO6dST+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB631606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 13:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB631606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso1187010eec.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796736515; x=1797341315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=pvTcxQrBjQMUkETGQ0LZygLH5XjK9zjspGJrid5aAncclCoNfgpT7mP8y6Ej13fsV+
         FwNftsGBv+Ih8XmeNNQrQGFGDxVXTQoKeUcwOtr6PQjKR7fiE1UUnDbOEZaalbP2eFej
         g7R4ZqrHowSxYmfQmSP0wZFXOSppuRP8tvj/iMJuV8prI8L1lclhdMw5cqOscag48VUz
         8ZLWH8VioO9HEJfbS6695S2V/0ZVIDeWW7YqHPKdAzwNwiz7x1yLa05EJR77XNztLcpC
         d+DoE8T1SHhPd8vDX3Ohk2bSh+M3AtoQWyO9WltuRvDSTqz8LdQ7O9Z2wDfiFNLdL4iS
         QYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736515; x=1797341315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=GIzuDl2N+FL/fjJ+bsw5VVwcOySAFdOhbvWdIRj0ffgDG+O0H1UoCY/wlzkHxe+Y2y
         W//aTSlkI6XE3XQ7/NH2JDca02F6IiGUmaltzYhxc3Hz+FGjl+btg5qSFA60hDMV4AW0
         KsjCYLAfmCHikKuyxTGItRoSCMwPyI2evFR1lHyAJR/lf7XUsj99q8x7GFHFBeXq+HVC
         /DaM6O46Uae40fLUE4ggahOX4VFEwatqsHjbhuZBk17h5dpUArxqgvZOs3J1lMBPjbOr
         qAVDtjhQuofZU8Kgwf5urrSeM/qpjaDDbtLeIE/hsMB2iNDrVnaf9F3vPv4rCxPwuG2s
         r8Fw==
X-Forwarded-Encrypted: i=1; AL+hErE0w+yKMCXoZ0ES43bA8aYVFSgSYF3PswT7Fw/+aR7N91r8Qc1/FwJplAQfzUk+mN+vunnBhcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4sKT8AYgClGE6PUuWySZXyPYdfYYqHzfGqOVcPa1EIrDIW87/
	4PBOb0jcHpxk2i5QmAU/Kzbk3f2s/o//XEvuGEsWWwra9JEZCLWd40b48gVMU2+f0pc=
X-Gm-Gg: AZFdTZcVveKDOlR1fAtIKAZ6Guz0TXsDiEsFarM9t4lFoWq1sG0PkdpJH2z8WZBsh1p
	Tpw50V8KfHQNSXRXnxbNXp0iK/DVh7JY+zIyr99XkGdql/XpXZmiGxJDo0h1QsOXuG7aH70ma3D
	Lva1Ofe0AaLzo8I+vvP0XXdaVeaeyRCsENzPy0a5x8pRDgihsBQZD28bx1indLC27V3Hs4GOQg8
	9SOYDvKl4wM2vEP61YDfMfiDQiXBC+h3DD8p9UjYrYXPkd2+2LUYIUn2mFxxFtuPzVRagE/R6S6
	zbzTTuH9iDfhX2wCRBWjIwMyk/XXcOFj/Rm8OaMImCmUXBYcjb2eaLsXHqcNHNi2/CX5a3CXMm4
	HE9PwXfVSWC3NwzVdXVIHaB4ukeJs2xb5Nth2AYGC1CMpj4clCtdq/aoD8BJIy53Ou2MakHPk5a
	lhQzoe770QUxQolyKuGVaGrPTFsR/whXFWTrA+5d5fa2KgIqvlOr4oV6ridKNWSG0rGCuBYCt/q
	Gz1ZPXr6CdIi1EqDcOmc7YNhaAqbXeIPJC0lrpIIOlTNnbIOFpMG2A2yl9//GJaeb0vZ65SjXrW
	BMG/1XRl4iIzn6Xa16XW0Ab76NMixcdeyyYmma9QRiO/mA+CF6wW2TiChcdtUPlr1F0/9pewPTP
	dSZY2qHymPQ5YDFYvjk2wkKLYDpZRLIp/UbgDd7FEZbYg81I=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr13598985eec.40.1796736514616;
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm53667657eec.27.2026.12.08.05.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Message-ID: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
Date: Tue, 8 Dec 2026 06:28:32 -0700
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
> 
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?
> 
> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.

The goal is not specifically to use io_uring for tty connections, it's
to ensure that the kernel drivers are sane and predictable and allow the
use of proper nonblocking IO for any device type, really. We have a long
history of shitty and unreliable nonblock semantics, and let's not get
into the historical mistake that is O_NONBLOCK!

And while tty and model speeds are obviously low, there's no need to
equate io_uring usage with only being for the fastest and lowest of
lateancies. While it does do that, it's also just a generic async
interface that you should be able to use across any file type,
predictably.

I sent out 11 short series for this, with the hopes of closing all of
these gaps once and for all.

> Anyway, sashiko turned up a few issues, if you want to address them?

For sure, I'll take a look at them.

-- 
Jens Axboe
