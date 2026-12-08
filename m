Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717721;
	b=GrX1/2iquwDVG5wcCOOnejnRXTURH3ccweZAPUh1CEKTj/SmugWduKJGY0+XNkGpxNWf
	 K3uhqEgYEX3d8wS3W0GPX9SFFmQ12alMQRcb1OAu2KVHPx76jkbOWI2BlN1zAOG8cWcMv
	 UDERSmvSq7RUG9hpqiosSvNAkQMpOHuJA8W71NWJ01pj36kyeYmYCUNYCmPrxq1REkxE3
	 G/5bzw3RHcV7gHVrmBR7nynMPZEWZ1XoRe7ys2lBo8ZQqJPUxaEMsGR6+OBRm94ie38bd
	 reahiHjKZvBEyZT4Fgfb8Nn8IMLJ8mOyLLoTGCKmuDVNZ8dPpB2w+cICKjFWA63ATTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717721;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=LLOqY/b3Fzp6EqhtHhZPp98UD+gdD2AXF10/+lHLdRP76jwJduhNdvPvvAs8f5/NwbK4
	 gZMw7gVM5JL0xutIPB+BmX8ajjDbXAelk+LkoXhhKdNx4ERSDPTJA6QwGeN62y5Ia08Ey
	 1ShDf0QH2IWFyw7q0Ae+bxzW6fy/Z9WC/oZc8zxxolvwHpanMlrwI76lt8xLDKQeq1UA2
	 A3I/LadHZdo4nN9101S75JKmZuwwSoUzVrMClzieQuXyJ6iyvDpN68v+FlfCJ5PCXWzBd
	 MGLSYkRgtFtLQaVoyjV5/Wt0oOfo7l5CDUdYamgiM0is3lhEMZ9SuLo80+6nqiD8FRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44727606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Te8sdebf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ERCFkFKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796717720;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
	b=Te8sdebfkwfLDjEYDMjQpLnL51etJTtcbXYo4ZXO790yMyloN/MqcZpOUIivrruo5r32+0
	jgf3mMed0J370+3uFsU+2hb5Hs+rbzE/W7e1ohk0mrYMc8zlUMxHEx/SaAjJbEIjuXvHG9
	J8IPg+/In/LBfW1j99dkztl5HS7DVYM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-BqOyJCC6OWer-Bg2lXqkCg-1; Tue, 8 Dec 2026 08:15:18 +0000
X-MC-Unique: BqOyJCC6OWer-Bg2lXqkCg-1
X-Mimecast-MFC-AGG-ID: BqOyJCC6OWer-Bg2lXqkCg_1796717717
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so3582170f8f.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796717717; x=1797322517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=ERCFkFKuM5FDflDuYUpk0oSz/FXigq/5eJ/r4zog0XPPQvP98CXMiMpRiI0XjRNjM4
         ZoEIuX3QrJcUK4I/kDKNqWh30cTQdD3xwS91aGBhv/M7fSR3kXrkd2g0cCkNat7WbzaP
         wxsADwiBuipmOBrmaBjx3iDHBdfKSsJRn1KdQ66MFIfZv3yLKytdJAGlkmg5lHfcq9En
         taW0Jk0GRQp9KFyi6/jfzvPluVKg4oClPdUP9t+KdOPxGnBtrqPbMFzdxtpcikY9HOba
         YSnLmhzKl9yEv5WwUqHfczeAWzbNYDai3A5cTX/BWRcZjZUuOntMM4aDOcxFTImT6qt3
         PC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717717; x=1797322517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D4oYGnAaY51gmprYigCzXKsW2fZLfnVwGEZCU2WW+UQ=;
        b=ZQt0+aqh7Mp98G+w1EvUh13u+d+Ot4q1MIQn8Xgb96h3ld3YnFl38d2XynZvwepktz
         fW6BRDClBndMKCArqQAzWgnVlGbWhzKCzXyw/69O+CYVngA/+sxwWF3Iy/SP5nAf3bD2
         c8wVK2pggsDGGVButd9rI7fvlOXxgLz9d0c/Z9DvOH6GH0R42GvD5cRvApI4cCM7KeNL
         CXryoG6XoYPtI6A1n/AbEeaIPPp4Wee9CBckSmVmGb4zM5Tq0YJdrPfuoyOHRpjGVJnz
         8GzexQTybMGJh/f9ZqsUsK+SsET34pFY0RIP731ywL/B76Qbdlx6oxZhhnPLqk0NbbYi
         Irrw==
X-Forwarded-Encrypted: i=1; AL+hErGY0slo55fHs+UEho5bwkKlSxXpYQCHQYw20HaWpg776d3pAH3BWSQQ2QCXbcLNCXBtXPWrvbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8rdGCPBvZEZxYuBqilQGiTHcFcB+mfVC1xvWIYcJ8qDofk2X+
	yy5VyVfc/ADkKWNAvA/yASWZ7AKYZsK4qVd16Nl2MAWOjBudgiMrAMsy0PIvIolzWNXQ5yiqZsk
	AsLsbax8aDLCrEJ83JxCikfsDiKusMn6hjDWb20uLPsg5caTcvEqP4C/fdg==
X-Gm-Gg: AZFdTZfdqbdj+WXA8nBSkbjv2x6onqNPqvbqY7QEIiNz6Y7rMhJN0WGldwTpKtLS+Ls
	u1kRoxchwibMnnz5VgmRMIajDYud0yoLtYyAg33RleYKuxtXzZC6cskFIDSjBtNn+6x6kTdaV1w
	G+oamtllDEul8d4VdVLENL96a6vg8vWEn0g1nBC2ePSPUnsyBvXfo640L3y8+PS6OmM7qw5v3kQ
	9Rjt+P5+P83pS98X+ly3RVUtQ/p0ac+TbA4DNonW9gUMNXVK0hPUfjkmuiMXC5lTIXEcSXqxsgL
	UXJZ0x3fv0w5iXVahHWKvoznejxYKg/ktQzUo5gp3110EcRg6JoW9GafRVLn1FlBoORuDSQJM5i
	2MqVeHNah+4uo55KScBfA97DWztW2gDVELF+nMGoY2ArDmYb8FDuyn4YXgoCq5oU+jOFK2VkLFj
	g7QSjwnvRVqcuPtaZAvXWk15aEt5BVhJoxiTs7uy05kHw=
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189572f8f.17.1796717717018;
        Tue, 08 Dec 2026 00:15:17 -0800 (PST)
X-Received: by 2002:a05:6000:4b1e:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4d1e89e5b45mr24189527f8f.17.1796717716580;
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm30866284f8f.38.2026.12.08.00.15.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:15:16 -0800 (PST)
Message-ID: <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>
Date: Tue, 8 Dec 2026 09:15:14 +0100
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
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
To: Marc Kleine-Budde <mkl@pengutronix.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org,
 mailhol@kernel.org, kernel@pengutronix.de, linux-kselftest@vger.kernel.org,
 fmaurer@redhat.com
References: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207190408.3269333-1-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Marc,

On 12/7/26 20:02, Marc Kleine-Budde wrote:
> this is a pull request of 9 patches for net-next/main.
> 
> This pull request consists of 9 patches by Oleksij Rempel that add
> self tests for the CAN J1939 protocol.
To be sure I'm not misreading this one - keeping up with the
incoming flow is hard.

This obsoletes can-next 2026-12-06 that in turn obsoletes
can-next 2026-12-03, am I correct? Note that you don't need to
resolved any sashiko reported issue: when/where it makes sense
solution could be deferred to follow-up (especially for net-next)

/P

