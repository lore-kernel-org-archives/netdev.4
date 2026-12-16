Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440991;
	b=txn2jHSEimN1tdsf6ULP6MWOKFk+Ak6kGJ2juSJ8EUkaeeuVM1ky3J3RThxgegLQa8rx
	 YSetW4Fwm+ZUpx8njqQpTUJVte//wBMAxOLrWU1YeQEq87qzmuj3N6gyJz3TmsasnqgAp
	 qDcvAnQq14/kfsedpwo3ecLafeN+gLh9TFyk311mpa+yUtHV42Y3Y+Faft0u/VxuqHaGA
	 +1x68aSuu8c2SttrHLiQvMXxSjZDp5LPCUiPmKnx/I+Wmvf6M7viG7R9MsosXgg4XRVgK
	 RxhSoETTJXHc2GrwRXgfC+IwZFed1SPPrTrxZp2S3SEPMd8C64atjjUa47TPUNpWqjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
	b=gF1OqWQE4VuQjOjmyrv+lgoEwBXYey+Xu5reBrByiQ3AZMvsauv5Am5MC9Lz5eHDf2s5
	 DIA2Kipl0Io4DSJ84eM8ylOPHDE8osRGeQlh3OIEfG71Yg1YDUk5C1L02Bkg8UYSIfS9U
	 yUsMA92wdK4D3hn2HHpmPdxJJjN8Ul4D0k0mTupqZ3AMTMbBc55+M2WtQiJuuqAvV1/t3
	 rwq3Q9614V9+13Sg8HBTn0aIvgNzPp9UFGswZqVqFNJHqDQAeDWO4rZwU/37/ZBFuew0B
	 PihcTGBs850umjRHoQdP5Bmqq3XmIHC3dJc3S91OrkNCfdW1g/11CWDIX9ztlFqz+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4F8pgUG;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A0A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4F8pgUG
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso1171289137.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440989; x=1798045789; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
        b=F4F8pgUGRgc39dqfSx9aBc9Cl4HOZaXIK5ycggSzfHrYwUNUHI3nFtIRb8T/L8UBp8
         9j4xFUDQ08UcvU7EE/AnJi7IWvWGhYHSbeFH+Aix9N4Qm2K0k7oZkDNxwEn+CKGBoKFZ
         PUc9lQ79qeynYKUMy8HjVlHT9hDu2J4ZGeE0EIzUSuh7jX5AGA/jAkYjGvaUwXMQrtY5
         8aaZ8ewPE54PEyk8fuC0z8kToEpA64SHNLjb58JVYbp7cFlmJNA/XNjUFvfvLt+7nNmP
         q7oBMNoNU46+C0wwBDk1dgzF+WWm2E7WaXr1t3+/U6Sn1EzCxW1d7GEC5JQevFWB/gIs
         EIbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440989; x=1798045789;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35Bd9C8Wb+/Ba6NMQE0Ou99JAveL2Kuj0aYOIXdSDcY=;
        b=TTI6NyfTvNJmIte5fKHLzdspiNSl/4S2d0QeKcZvD6NXiAPXCQSbW0CrGaBSFySw1p
         HueRJrWia/wS7+u+s5ub77u5LFwX0unDRml4UNh3Pot3Re/TIYA7FNo1uh5Obk5KkwI2
         DB19rZ3SpJs8uSBiYeIC7vDJrJNG1AHTpXV8kBf5GHhGlLJQaNJMZByEPgx8MpSprHt4
         sao0DjU7f56g4anCy5vuARiTUf6zY8S1yq8Rm+WRA6yn/IGXJERgtSWtF2hCDOCd+xoP
         qRnVdY/p2xPPxBwhCXRci2YKkxQYahuD27+BfK/eGuamYB1f4PzYAEzqHWDKiDl3rhO/
         T/7Q==
X-Forwarded-Encrypted: i=1; AL+hErFs7Fr0BlndJjWBdMASpdbwH/mSSUAdkmM7R7+CFb+9U/Vr0kR6OarA/PBaFXNGbUaPiJTtjjA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLnsx8N3sLKh1xg77xW/NxcmkDBB3TaDDZjUyfktug/ZEvx7LR
	rJBqh1a5FGVLAOJqY5bG9F5nPt/DZ1qJC47NIJw1RPnKxbsv/SQL0VMg
X-Gm-Gg: AZFdTZeJoB9iMJeDuC+SiFvqLZpOcWq05rsJ/FTQ7gE7onONb80ezr0G5FXuEDyZTbH
	ltZb5cssorYzFH8CrfTdsvC407HRRKTj8VKKu25l7Z3DXsdhNodY2noH/mUwR8A7dj25VeQaN/8
	53DFfm8BDTd9p+HHP3EmzBLAHN1uCEK+DSOKJCBNPSBvYGYoau8xUsaoXWCilmIlfHslhjcMPxM
	YjD49v2ZprQ8pqtz0pZxjTkFQObXxbwvfpMhHqnlmFQaKbzF+a+UkfTP4867xDaMirmrPMqZrh7
	8mq0iEHfiQJ+Xk6BnlhTtNYl9lHlPQatiqGoNnNDWOKNP2nDv2w8XAqF3T662k9F81mwN1yFpxz
	XVuYdgM7lDtGIgs8zfVT1O6N2dyArIUrq77WKgJ8r+rg8t1ZzTcufYBNf4eyYyFPTw532cPJkot
	1wcFzq/Zac1B6hP0Oqv9CHb3BPAS4kxMCgCk6skr6xG1TNgbylYCPAxwtOGY4+ae4PxyE7TrcFv
	xeYEXigu2haEi9t+giewv2XVUEiVLcrL3zMNrZU0zkXdIdbMoYR+55hRBaMR56rLsxMSezpVvSm
	ehqpWZ09kOOcj0Y6wv3/w2A+3P1+CxZVLFA9xnSZb2DsuxUA1iESbrH50fovLmtcEeGDwHaI/lA
	jVjH2CNa8z1/FEDr6zWDK+KZ/ZasVBi+AgSPZMe/3mMCRDRs5hauL/i0=
X-Received: by 2002:a05:6102:149e:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbd02441admr1931339137.24.1797440989359;
        Wed, 16 Dec 2026 09:09:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc083a179sm1890345137.11.2026.12.16.09.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:09:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:09:47 -0800
Message-Id: <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: "Eric Dumazet" <edumazet@kernel.org>, "Neal Cardwell"
 <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Amery Hung" <ameryhung@gmail.com>, "Simon Horman" <horms@kernel.org>,
 "Kuniyuki Iwashima" <kuni1840@gmail.com>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive
 TFO.
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261216054342.1697307-1-kuniyu@google.com>
 <20261216054342.1697307-4-kuniyu@google.com>
 <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev>
In-Reply-To: <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev>

On Tue Dec 15, 2026 at 11:06 PM PST, Jiayuan Chen wrote:
>
>
> On 12/16/26 1:43 PM, Kuniyuki Iwashima wrote:
>> Currently, no test covers the scenario that preceding commits fixed.
>>=20
>> Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
>> Passive TFO can be parsed.
>>=20
>> We could add the same test case for legacy SOCK_OPS later if really
>> needed.
>>=20
>> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
>> ---
>>  .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++-
>>  1 file changed, 91 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c b/=
tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> index 244605e69e40..4f7302422f4f 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
>> @@ -71,7 +71,97 @@ static void run_hdr_opt(void)
>>  	close(cgroup_fd);
>>  }
>> =20
>> +static int wait_for_estab(int fd)
>> +{
>> +	struct tcp_info info;
>> +	socklen_t len;
>> +	int i;
>> +
>> +	for (i =3D 0; i < 100; i++) {
>> +		len =3D sizeof(info);
>> +		if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
>> +			return -1;
>> +		if (info.tcpi_state =3D=3D TCP_ESTABLISHED)
>> +			return 0;
>> +		usleep(1000);
>
>
> Please use a busy loop with usleep; the framework has its own watchdog.
>
> Nowadays, the host running BPF CI is under high load, and we have observe=
d many
> connect timeouts even when the timeout is set to 1s. This is especially t=
rue for s390x,
> which is just an emulator.

Agree. Applied first two fixes without selftest. It's not really
necessary anyway.
