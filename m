Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674450;
	b=NaAW8zMhoyTeJa0Tzd97Zjb9o6Xc//gWdnhYcx4Pyi90S2aFW0h9aZ/OfJspPDPFXwtu
	 AaoSK1RibpZIGkDveSG1NmqMdGmq/TEZyxXzyruru0M17EbhBbXXlcRJ5oSnhVa01MASx
	 m9MjzaLuDJHkTRyiPpZJFiLrdPC6SoNP06OAdvvvsSLSVhVBRnQejqoYJ311p3TkGk70+
	 gxgwv4Un2HUeyW2fcRofKVe3NevhdXpIZCGV/KzfGf6F0gngNfc7HfmghdHPAWnG5q55C
	 66EBLSkjsQXldzpUg5OPtXR7630rkerh5Ttzt0/FC/LlzRqBLWz+xOchxtoTSD4LMyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
	b=y3Av22oIDu3POhKR38U3b7F9a9OLLFqqKlx5iQxahfudNXmv6BX+RhR1mLNHDdyw7Kj4
	 6/1myrS3h8c+C9gbpfc+q3/g4dCaIK5PUjUZI/zAcvYCOApyoj1XTSRZPV5GxYqmYOS7O
	 N92iRIRitnOIq9MwnEWZ3CMe1yarKKXKgDcr564tbWkPD9oQu4OUqjuqPVbgG1e1i2Y01
	 uIyF/qnkPoCRTqruu+IK3Z7YRqYUySILB/FZo5fLkNE3C58TrxjtKgyUOvwigUngteBDh
	 Uu4jb5BrnSpb8Jc29U/eqAHmBV/RLiqYdFLTYGnooiUHoWTmLbfuDrCKTLELdHI/UFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b="CzPj/5mE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91E2606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 20:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=CzPj/5mE
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so2480274b6e.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 12:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674449; cv=none;
        d=google.com; s=arc-20260327;
        b=AMknyHh94Vs6Sy4tk6yBqsB1+o1R90iwsue7zkhSCaNk/vRkax83+9uGs95wMkbMCa
         0LrvnJxF65BTm3AD5lrhRBR5aaxVvODcKkdlNgi4p4/YMLo6NEZ+uWtY/Cpi20b5DdKg
         M430mZ7xmWiLm4fcFzw4JMYC4wHdDA4rPTewv2xvZgn3Zk8FTpMNQt6GVfeBxTv5mj7n
         aKeOD+Hb81lMkfV5tLZmkTSYuOHERmUovUaDKxsRKOBHTkHjLMvL2lig+uLgKtPC92eg
         XiivFODGhtUDfrAnaxQ2Pd4BxQ0bn5YY3r3xYLgL13jeB7ceZfY48PO+k19Syjm/gN+l
         CN2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        fh=m0kKenaKPtBt+736ncEAsxaDQVSxx0FooHIyJ9GZ6lw=;
        b=owfjTYAwDk6H40JnYX5UgI75ccZmBN+k2stfa17XDHLer6X+oiFa+BHUbFcJgYupAu
         W3g68eSdE4IfOz1RvAjZIXiTSw/fGD9AO3skwqUYEcIbR2JfLM7POyGyKeBuq8BhpiO4
         Cg4IgM61DTqt/BzjHoBjibMvgaNShHQ1Ci2lBUG8qyrJZDFNpOPPyFZNQeDDEYIPBMww
         RfAMK19qp7KcxsrQHZGvwHvyYR5nzGWTTYQNInmGNxRtE3+1USbxUC5uVGHkuSzO3NPn
         Trqb2Zvi0sdhj7hgik28+7QNLFTXwainXN8Gv/v24/L/U588NW65L0B6Pcp61YQNib/q
         VH9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796674449; x=1797279249; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        b=CzPj/5mE4I9bdnI5NHwQUCDLMg+KqjVnaywUa/GSogw5e3eMgH9J2V9Qj55EYuyyA8
         Z8gunhJFR0DXSyfMUIS2oBiboCt5DwaPsc8ciFULJ4eMRo5HCxh6r+MKbhXwGhweiWv+
         +Lbgg1AdAsSx5PAzfWxXarq7Aip/XCadQmLYWUCrkK1mnjJa8q3OIni8pF6nxuVsx8Vv
         CAYNzrcCWdia548Akl6odqazBVe6Dxq9xcT9nOj+lNVdi37P0TDmZlTBW5np9kkDlo7b
         9OMM18HWcdsZlg2Yhudah6qKUcnwuta76H3cLzzmqveU+WDjRXKsMQKELnFDHFcp3VSE
         jt1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674449; x=1797279249;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yG+WJPUxVdz6qwH/HCREfyZiKi8WZoo/lf9XA7yszuY=;
        b=YyZixbT1fJ9J/ZlQb+vv2JzMbY+Mw8rl25k9ElmqSMA0KcXcH5pJScU9D9Eu/B6afR
         IYNOMwTkknTkHgDpn58P1rDNyD5tSM6FT8EZ0m+KmvI8kQBHfHUKC4j8kZ1K/4uPh28F
         bNwKrWhnaDdCj1Q+f03sBI5EUb9Yux+K9drTkEOQPXXjDmLTxHKpqKb7CmV0Y/A3V4tj
         Ut4+8CNKzGfY2ryq1h0UGcDnp4QZovehgK5sL/+jSckfAGcierOKAJx8PipgAB9f78Fs
         EG7geX9FMfLNwz+2UUwERxXMLPNn4M4ykLWGxCmgTNO461SYKffHAYrOJbMkgoC2uKqY
         BDZw==
X-Forwarded-Encrypted: i=1; AL+hErGiBRnOe/KL7+brw86dgjW8i7YwZWFUsS/crCYsmGOO2dnY0Yz662QVk1RtUsZg4ceTQF0Nt7Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fEUhPcrR9522qQcQ8kYza9RgEIk+nJnILetBE5hpNwuV2xEDS
	FjEAXDPesxC9HefoHfwtQonCiozZ3ZERIsGS9JSq6a90AHAy41oc30Qq+mk85qxFpDFukK6/lHv
	ldtAW2NdKGUK68cr/EPsakB+rHyrwu35RDI3QhqiTldE=
X-Gm-Gg: AZFdTZcCVjlzaAADx4LLUyfmXVIh6kR4MvM+gHskYzFkxEFcZJwV1p1E5cvrfZxNMog
	fNn0IzpzDyr6Ot5/d7oS5CSYEKphVKu0rJo5kVyUqaD0lYLiJJa1jP7cs+yf5X7Z7qRTum02yC6
	4MAoMt4aln0a66oyT79KOVgNqFwS3YQhegzahvpHlkDSoawejbdqjGu3HzT5Qc3eXbQj0eGTJEa
	dlIu/5PCmPWxDzGepaUOWctJvY62yknw/Uu9F6XEXtpWB5yEbaBvPeKvRHLLyL4SFfNrmxYx/MO
	8s2Aqhos0J2eapKHxt6HrCcWjkLTuqk3gdCkcaYNR5ti70mdh5qYDv34PwAHTeZExMOwp/z0u69
	iE2X2xByjjcdihKKTKIj8XHrzOT4YM4WbE2UBqbGmsHb8qtwmXRBX+Wk3IvBWQoF3YnqF5vtBIB
	o3gQmMn2ZWkbZUYaFzLHEE5OWpiaDqAUs+PtsQGtKQjM+VoLF14ad5RzaIr7Peax4afgC5Op5ve
	QU2hdWNgtuLPG5RrDKsM566dXxGuV3qvA==
X-Received: by 2002:a05:6808:30a9:b0:577:2255:61b5 with SMTP id
 5614622812f47-57f2071b53dmr10680074b6e.30.1796674448944; Mon, 07 Dec 2026
 12:14:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 14:14:08 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 7 Dec 2026 14:14:03 -0600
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
 Mon, 7 Dec 2026 12:13:57 -0800
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
In-Reply-To: <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
References: <CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com>
 <179640224249.3305.2809250812772533091@kernel.org> <CAN2NGG5MQMDDwCmQRxLEwOCpjKHRPv6rhhnWFo+v0+4u9kJcjg@mail.gmail.com>
 <axcF9lQeP3CMkhe6@devvm29614.prn0.facebook.com>
Date: Mon, 7 Dec 2026 14:14:08 -0600
X-Gm-Features: Aa3M54rgQcAss89oE73ghJuU87LNhqz-bUDdDcwckX_4Zibl-h_D6rAqyeZs71g
Message-ID: <CAN2NGG5VFcWfZ784KkdH8RRmzumwBVLWxs1by_Hs2FUEwUPbew@mail.gmail.com>
Subject: Re: [PATCH net] vsock: avoid narrowing the receive queue length to int
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: netdev-bot+sinfo@kernel.org, sgarzare@redhat.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com
Content-Type: text/plain; charset="UTF-8"

Hi Bobby,

> Would it be possible to add a test for this in vsock_test?

Yes. Since it needs ~2 GiB of memory, how about making it opt-in?
If that sounds good, I'll add it.

> Possibly an SIOCINQ test too?

Yes. I can add that too using the same setup to check that SIOCINQ
reports INT_MAX with the separate fix.

Thanks,
Ryosuke
