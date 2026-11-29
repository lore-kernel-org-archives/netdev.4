Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=145.239.82.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979018;
	b=F9RzdJ6p7qPmBLdbHuOjuw5KyxJnsnXiI0Mj09V70bTz57rOjXxsHVPviC7klgHkPBZk
	 wJX3Xo90ntQkBQm3JZ3VQMl5yLVT0ada06qUCg0Gxe1tSVBa1baGKfIuGxbcrwEiDKJnj
	 htIC3Rg15+qKvvGHXbcdCpHCg7P6vzy3bqfknbS/B93kYvAUHX53rHDu4aUZ1XgmKFqbu
	 CpbcPjrsdJXbMY+GuV0HIWS1CWvlGCmYQS1xmeGye5OO2fnHiLDLs9RZeofk+tWGO1F+V
	 Yt9KiaDrlpi2fZrcPg/xg67Np5fuYcVfP9qnLel7psGsuZxHgfE7ZymFnK4SCH+DoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979018;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 Disposition-Notification-To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Sender;
	bh=g+yY4KTsyt8qS2aDX9dCFeSdVfAsaL244VtvICfbmGQ=;
	b=Ntpiyf4BwGCujPwL8z8lhALRQOZcCkDlIU/GBH/DClZQrff3HeEHQLGGmlz658CFa4Cp
	 Z4Cw8rQdh9dGy8w4oy5RQMK8I5h5X7oefefqj6CecyFSEHmhZMTDIy+gzbAb6Hh/a3H78
	 GthZhh230sxPfAV2cRoJxNItjyZ11ClXmM2DkoWVUfy7+N0t1aAzg+jFg5HTXfF3IVyf/
	 L3mBXWPyNhMaFt6EoxT+sx7OGPBv+SWmmSgqIZG//1nerfX7Q/UkYFLSBRn9Zw8X2uUH8
	 +IJEBS1tPnOPNtMHsYO8Ag2YjK58eYrpCbkPQ60eSFCnyIILY7ntKl8iYzl7mU9Xvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=maciej.szmigiero.name;
	spf=pass smtp.mailfrom=vps-ovh.mhejs.net;
	arc=none smtp.remote-ip=145.239.82.108
Received: from vps-ovh.mhejs.net (vps-ovh.mhejs.net [145.239.82.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAD9606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 19:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAD9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=maciej.szmigiero.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vps-ovh.mhejs.net
Received: from MUA
	by vps-ovh.mhejs.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.1)
	(envelope-from <mhej@vps-ovh.mhejs.net>)
	id 1xXkBI-00000001Nkf-0EGI;
	Sun, 29 Nov 2026 20:03:24 +0100
Message-ID: <27177991-fd89-456b-a440-a56a616fdc02@maciej.szmigiero.name>
Date: Sun, 29 Nov 2026 20:03:18 +0100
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
Subject: Re: [PATCH net v3 2/2] net: wwan: iosm: re-bind the driver when the
 modem rebooted during S3
To: David Westen <davidlwesten@gmail.com>
Cc: netdev@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>,
 Johannes Berg <johannes@sipsolutions.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261126194143.32283-1-davidlwesten@gmail.com>
 <20261126194143.32283-3-davidlwesten@gmail.com>
 <fd2a9a0a-106e-467b-acd0-7045410305e3@maciej.szmigiero.name>
 <DN659J3QCZRL.2PU3PICXJW6K9@gmail.com>
 <26f19a1f-8f60-4402-afc8-96fe46611998@maciej.szmigiero.name>
 <DN6Z1WC3K6J5.28NE37T8TYXAZ@gmail.com>
Content-Language: en-US, pl-PL
From: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Autocrypt: addr=mail@maciej.szmigiero.name; keydata=
 xsFNBFpGusUBEADXUMM2t7y9sHhI79+2QUnDdpauIBjZDukPZArwD+sDlx5P+jxaZ13XjUQc
 6oJdk+jpvKiyzlbKqlDtw/Y2Ob24tg1g/zvkHn8AVUwX+ZWWewSZ0vcwp7u/LvA+w2nJbIL1
 N0/QUUdmxfkWTHhNqgkNX5hEmYqhwUPozFR0zblfD/6+XFR7VM9yT0fZPLqYLNOmGfqAXlxY
 m8nWmi+lxkd/PYqQQwOq6GQwxjRFEvSc09m/YPYo9hxh7a6s8hAP88YOf2PD8oBB1r5E7KGb
 Fv10Qss4CU/3zaiyRTExWwOJnTQdzSbtnM3S8/ZO/sL0FY/b4VLtlZzERAraxHdnPn8GgxYk
 oPtAqoyf52RkCabL9dsXPWYQjkwG8WEUPScHDy8Uoo6imQujshG23A99iPuXcWc/5ld9mIo/
 Ee7kN50MOXwS4vCJSv0cMkVhh77CmGUv5++E/rPcbXPLTPeRVy6SHgdDhIj7elmx2Lgo0cyh
 uyxyBKSuzPvb61nh5EKAGL7kPqflNw7LJkInzHqKHDNu57rVuCHEx4yxcKNB4pdE2SgyPxs9
 9W7Cz0q2Hd7Yu8GOXvMfQfrBiEV4q4PzidUtV6sLqVq0RMK7LEi0RiZpthwxz0IUFwRw2KS/
 9Kgs9LmOXYimodrV0pMxpVqcyTepmDSoWzyXNP2NL1+GuQtaTQARAQABzTBNYWNpZWogUy4g
 U3ptaWdpZXJvIDxtYWlsQG1hY2llai5zem1pZ2llcm8ubmFtZT7CwZQEEwEIAD4CGwMFCwkI
 BwIGFQoJCAsCBBYCAwECHgECF4AWIQRyeg1N257Z9gOb7O+Ef143kM4JdwUCaZD5QgUJESzD
 fQAKCRCEf143kM4JdxkAEAC9cPa1ONCizZerNCJR9fI1ezsYWjNYpTWoYWT2vWug8repG8EJ
 E6/l300/TRf0kYy9vNC0PUe+uJeJig2HxfwuCAHECobvvANSEq+KTUXq1sE3tJ7ZKCZwDiR/
 zs4axmFlZVzFUHkzCqH/y7xBBHHQJrtSD0W/Gs1DbCb1xCblyE4uzQ9DytlxkZdVgXt3Fmm8
 Xa6JAxoDnUktl6LWpQ4tW6IRXN4gOQeRQKzREIIbk1gEvba/60JvuS1GX2KK2/SRODspF9TV
 5IKHmnepKOSpwLhkR3U4uV1D/4aqcJaDsH1krdAse5nkyXXQ7aBMvGLx2KADaoq6uhBFswyZ
 L7/AuhKEq4+YTuvE+EBYJS1YXFCisqQgG2zDGQc2I5AVpQlF6isKa+kcQBT7V27XuSrcsYdH
 Op7nJynlyBg7nYkgAdy+zLgQ+0fgCmtWha5qJUP6oVWcMfA6btSiN+rNkMylqgXbkeHgdDkr
 1+VshxGvQSMm/4DStFJwZ7zEln9qxr4AQbfdugNZmMb3F/haKvUuNh2TJHICgbwjEDryZipf
 2iUjqBVVzW4ut7fgHkBq9yw2Vy5ryr+R/N/1Pja6gvtvU53dfDIGXxBRGTQFD92xXVd/Ml8/
 G0QvpiUCuUBvVGJb8k0Xlx9CYWlyFqoNUevPW8e8CCw+j3i+H9tMPuvJjs7AzQRaRrwiAQwA
 xnVmJqeP9VUTISps+WbyYFYlMFfIurl7tzK74bc67KUBp+PHuDP9p4ZcJUGC3UZJP85/GlUV
 dE1NairYWEJQUB7bpogTuzMI825QXIB9z842HwWfP2RW5eDtJMeujzJeFaUpmeTG9snzaYxY
 N3r0TDKj5dZwSIThIMQpsmhH2zylkT0jH7kBPxb8IkCQ1c6wgKITwoHFjTIO0B75U7bBNSDp
 XUaUDvd6T3xd1Fz57ujAvKHrZfWtaNSGwLmUYQAcFvrKDGPB5Z3ggkiTtkmW3OCQbnIxGJJw
 /+HefYhB5/kCcpKUQ2RYcYgCZ0/WcES1xU5dnNe4i0a5gsOFSOYCpNCfTHttVxKxZZTQ/rxj
 XwTuToXmTI4Nehn96t25DHZ0t9L9UEJ0yxH2y8Av4rtf75K2yAXFZa8dHnQgCkyjA/gs0ujG
 wD+Gs7dYQxP4i+rLhwBWD3mawJxLxY0vGwkG7k7npqanlsWlATHpOdqBMUiAR22hs02FikAo
 iXNgWTy7ABEBAAHCwXwEGAEIACYCGwwWIQRyeg1N257Z9gOb7O+Ef143kM4JdwUCaZD5YwUJ
 ESzCOAAKCRCEf143kM4Jd4+KEADEBLxVKXGqinMD1nb/QPA0Rj35WluRdPIB2dcDcyTOtiyN
 ErIQQMhr0W4sxZOd741a2nv89VZKjzBNjihOZgbEuHfG/0lhIZ5t6aF7k4gbMctzQT7utzmD
 y5OoV+/VFHguLThwxRvCMkGEieE8Cb4muYdQgaq1s5ipV1IqF3cDYg2iGupnsYSgOfw7ZyvG
 9c7Fxn7jiD/wI9eL3AesCkVFbF0r/9yLbuW6vh3kd/+bORO1GK4snSjrZLi04bnihnDfa33N
 Pik3cmUZZANzo+HkADZjJ1pl3DZn1Qj8STk6YhaTtJhLKH4lteAlSS4xRIeoiw/2hbzbRr4j
 hnu96hf6ukM7E7oC89SfWGXZHbUds77MFyKvBTCMJnkQq+PbmYp1vgTnOl3JO7ARZ3rNPkHE
 IpOWDjHRyDiKVVxt2bKaELZrFGcYYTVXt9pUfY1xFt76G0piVr50+jTezgMmZYr7aZOrqlUi
 WHQjcZZbROLql/+ngphSgdthGIhVWrIMHJu1UxnRiwKc/fzDFUZ9hFL+W4ZLm+52TzMatpta
 oNdcP9rtsQjdYMNLuwysP4keDX8yBXADwJD7eQ+ryIIKh6X1lBMIWxeZG5W0DQ6/4BCUEbCe
 1DqkYRtZyUEzgAbaHliaa5t3dfCtSMz5cAbGqxarXc7bKOjA6P8hCwgP0tEypA==
In-Reply-To: <DN6Z1WC3K6J5.28NE37T8TYXAZ@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Sender: mhej@vps-ovh.mhejs.net

On 28.11.2026 17:07, David Westen wrote:
> On 28.11.2026 16:04, Maciej S. Szmigiero wrote:
>> I think for the issue at hand (S3 suspend/resume) currently the cleanest
>> and less intrusive solution is to unbind/rebind the driver as the
>> hibernation path already does.
> 
> Thanks, that helps. Just to make sure I read it right: do you mean
> unbinding before S3, as v2 did and as hibernation does, or v3's
> re-bind after resume once the modem is detected as rebooted?

I meant going back to how your earlier patch titled "fix S3 resume by
re-binding the driver around it" did it.

As I wrote previously, I think that the alternative attempt to detect
whether the modem survived the S3 cycle in this patch is just too
complicated and intrusive in comparison to simply adding S3 case to
existing unbind/re-bind functionality that the aforementioned earlier
patch attempted.

I think that any effort is better spent fixing the bugs you describe
in the next paragraph.
> I'd prefer the latter. Unbinding before S3 runs the cleanup against a
> modem that is still running, so every suspend with traffic hits the
> cleanup bugs we discussed: with a strict IOMMU that's DMA faults, and
> without one the modem writes into freed memory.

These are the bugs I think should (eventually) be fixed.

> Hibernation has the
> same exposure, but it runs far less often than S3. 

That depends on what the user prefers - hibernating their machine
or putting it into S3.

> After resume, the
> modem has lost power and holds none of the driver's memory, so the
> cleanup can't hit those bugs.

Yeah, but then there are issues with iosm code touching dead modem
requiring introducing "IOSM_MODEM_GONE" bit in this patch.
And also this won't help the "rmmod iosm" case.

So fixing the cleanup done on suspend with modem still live would still
be the preferred option.

> v4 would drop the checks from v3 and keep only the detection on resume
> and the re-bind after it, plus one check that stops doorbells to the
> rebooted modem until the re-bind. In my testing without it, a doorbell
> from the old driver instance crashed the rebooted modem into CD_READY
> again.
>
>> However, these fixes should go in separate patches from the S3 fix,
>> maybe even into separate patch series.
> 
> Agreed, the teardown fixes will be a separate series.
> Patch 1 is the one exception: the re-bind hits that use-after-free on
> every S3 with wwan0 up, so I'd keep it first in this series. If you'd
> rather have it sent on its own, I can do that.

Sure, if it makes sense to include certain fix in the S3 fix series
then no problem with that.

> Thanks,
> David

Thanks,
Maciej

