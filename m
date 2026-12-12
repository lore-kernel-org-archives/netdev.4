Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111571;
	b=ut2u+RL1af8jyc2q8GqFs+lo0mwGVrLcT74OWyJP3Z4aYB/jRrhCvhvz6Ga/2Bm7Xc5D
	 sDTMd72gRywriWiuKOgqifxe+PSTwScvOqxn4BynISN0fWk6jTCLqzHL6ruS918Rk0OBI
	 GVCVBtJpixoQm/4Gl7krV0yEgyZLDViFVQri9V2PMy3wuGC3CZ/tquwnZK4u5R+q/UvSu
	 Gj4XKYSPYyAwFoRN3k+cdeoPNqyNMq8WqFgXN2ao2cSQUfmL8KWIbX9D2mC8RTVhhpfXT
	 4G1VH59JHnqSQNFBE0iS9TkY/XcyhVp8PzANsjm8PXsk7ob9geLfDxQdfHGwgKJi0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
	b=OjPv7QNm8eopfqkXHVYJ/gBt/FFEz1DZJHLl+io7JCsYNQFQ24XGhF+h2OMAfuRpHGVO
	 UsmIC4E9pTodVFNH1B7UoNuKUVdLFejzRXGYz96WEoaMppXMu4/FPCgY9+EeNwp6eTMg1
	 AIvoiQG9KlLHkpu0JR3ti/tf/PzyijgK2fBbjc6fuLPGOgePB8PMI9HIYKaevx3EAwC/i
	 q88DLDwiKNlBVtUu7P7vpf4FDAV2wFEzwIYbS2qNKCvZNkAxo3iYx/+1sX9Kaw7v2p6GA
	 5UBq/n1/F7EaMvYIH7P5Lwq69sEIe901xkNeq1HnHSd1K1w/SnfdpRXk43gW92WBROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lyLtyAsC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F22606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lyLtyAsC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1312907f8f.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797111569; x=1797716369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
        b=lyLtyAsCUb2Z4+ys0mRObmDh813stl6NnmWf7e3dN8FzMaBghzsLHLHGDTDC7AA+FY
         UnZTSqG/d5GhtJZwWNfpGH/T6oZwtOq2daZvIVJjtIkiSwRc2jDv+WIWXvTw/2rJ/lVc
         gnzzk/+0hJJ4aEFituVYSypGsgbKj4QzbM/Zcy9+kVFJfEO2eOZf1V99Ft+gquLYvS4V
         LwM2UnKKQPF7opnzAdptF3lQJTVBCjGrPPjo3ljxPe1bLHKN5wbk6wixB15EjA3PgTQf
         xDkKvuXYliG3QnmLnUBSRnZk9D9f0ZjaGd2UqyCy1MLI9hH/mct6JtpPDkg4WB7zWh2+
         ByIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111569; x=1797716369;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeGOi62Hzju2/gJMK1cETmWlgFFXLH/wbqaUyec6W6A=;
        b=updBbqbrK8c+M8Di/7L6Zw7J0N6HK9wWEy3BsqHUPjS6hRXDjaM87qAsSYlIfqYDLr
         3oEYVNfTFcVyVklpgJ1To7Q9js4Sr6lyZtNwwXIZ3p7MpM1/mB8kPYv9qmlDV4Rzm+ts
         2WALIxKZO0fymGYPlLhX+/rCkwj0H+WLRBzjkcVY0PG5nWyHHgtKQ2CHTLUssGjo/hr7
         fhCqoonIYL7wzPWuL4DgJlO5R5dE4C3Satcvtv6pBJC0GcME/l3DrM8GLn7Ej1TqegW9
         uS8eR23zxb85Y4YR47KCvI4YPgLjp34+sd4QJQt/i24pyWffKMnz4faXzFW+fxXvtn90
         wwwA==
X-Forwarded-Encrypted: i=1; AL+hErGsxV5ZNiZvgnarQAMWH8n1/YgPKS5HrA7XwK+BsyOj0tq3nlL4x6BWW8/bH+5gnlsh1z4YwQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUH1Oyrp8BWk8wK6TN2nVRobIn6J52vUIEJnySkIVJMrusggAW
	Z7h908Yn9KlaE1/1Jbp/7ljtGROJwWrcQjGI/ho7K6nNVF40554Sm93vYGuiYEXbVEo=
X-Gm-Gg: AZFdTZc2HnS6sB5hNwP3vyb5Xq6zbzNHHKRIAUW84aepupr6jnZoei7eq7kZPfveWGo
	7G2VSA5sVBdX6LZ8P3+cHMmSKkGKbeA2EeHfcW3l0WU+J468CCuRhZQZYqYTV7ti7wbPT+nxeKA
	9f05RCrQVnLU94lTr/JcLYWUDfzWzTBpVOWOeDh6baZALSCnscU65CF+E5Eov0CuVD7iSY7ECx1
	mjrclKPV8p26z4RybxHilh+d1U5CQLi/t1bc685e34CDeqo9RGLfjhtELLORJZopxjv+FSVn1O/
	fdgKSEfKWFv8oHoocJaWH8mR0AqgkNfhuw6MdZjbe8Ic8pcBkw1ws6Ju+plQs1aYNgcR3waklSj
	NiSGHilHQ7F2hzh545JhIxmkiIewPyFLnaOPnXYOfpmlPHvqlHaTCAadfY1eE1ycc6d2R1Cun1Z
	KD+R5alUj2ZopNtQ1PM9J0KMfeEVxZ+3tQFtI2XTWc8jJze5obTgoFndJDtOy50u0CcD7xT644b
	zmLky964SmM8frN2/B9cxX8Ggm6I1RnV58MKOksFIzPsAoPn0VyjkQnuxK6TUqdZFLhiqZFiB1U
	JkOMjoAx1GllBhf2haV2KTSX89fYQMXNXgYIV+Ky5utuDyf7MsVE2+KnWns=
X-Received: by 2002:a05:6000:1a8f:b0:4d4:1345:611c with SMTP id ffacd0b85a97d-4e555142dffmr3376892f8f.2.1797111569191;
        Sat, 12 Dec 2026 13:39:29 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b3ff5f4sm819396f8f.13.2026.12.12.13.39.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:39:28 -0800 (PST)
Message-ID: <f6bf778d-0dc4-47c9-95c9-0d0ef48fcf33@blackwall.org>
Date: Sat, 12 Dec 2026 23:39:27 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
 <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
 <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
 <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>
 <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 23:23, Alexei Starovoitov wrote:
> Well, can you just move them to a different spot, so they don't overlap?

duh sorry, I was definitely wrong earlier and on second look the conflict is actually avoidable.
I had only looked at moving the new code around and missed that keeping  dev_xdp_install
itself untouched is enough. In v2 it stays where it is - static and with its signature
unchanged and only gains an early return after the device checks when it is called without a driver
callback. The set now merges with net-next without conflicts and v2 will have it.

I'll rebase, re-test and send it out tomorrow.

Sorry for the noise, somehow I missed that it could be resolved earlier.

Thanks,
  Nik

