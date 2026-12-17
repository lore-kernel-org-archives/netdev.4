Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516269;
	b=vDCf3RNQloTb4A843R+6wtCpNT790u41Nt38ifNmdlYAT03Wy/k/fENPoyxG51gXYH7L
	 rqTxBq5aqjfg9ZfaS+IHlcdlQTBjTt8l3XrCKptUqLiWeMtgroMqdnjlnf7uuRZTaxVKb
	 MibZ3s2R0BJSkhVT7Spr+kl/YwaZms1GaR7MHshrKAsZitaXb2bAJHXxl4zFbdV2zwhPl
	 33W+fhlEOIBWj3pdRZFw1fVoX/eUyI7ZAhlILzTXvtxGcow8Zv70ohXwKGDJxm0oNoHYa
	 4roXgBzZ8SiuEsAfeCGh4ZZkIAgrs4lYHe0njjbg4bcfNUmZ7H1wmwvgtUALeNRto/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516269;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
	b=jtEA0dwJl9mHRsrJ4JL91VGWgntx5Kq+lwYH7/IU0qw8WRVWRMmGBS1psTGw6d5SOgMd
	 ahsyMKsBA31lIZ/SL/3cdMT91QV8lV9hXRvBN7zIgmPdt6Ip8bBGiRqENmfuAe0IVh6/F
	 /cMalTGaFKdte0HoLAWHPrGiBDGeiltU3m/CgUDIULZ1BY7OTv48l0AodMabi6N+8BryX
	 tHvtY0K91FkQCXwqzPpUHryscDGf14rGJLOdGQDoGJb916ywqMGgRGSayq76jLNJL2zGD
	 4OdPVlqe+9j5cr1iaiIIHW79uFA3JsB2I3Wu8JuolmRxWS9VV3RN1do1BHT9MBYcLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MMbtat4g;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gbUP5LQw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E42606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MMbtat4g;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gbUP5LQw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797516267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
	b=MMbtat4g5BIopSeglkUBPysY2gHmEOCSW9qyVbfS0r0Jgz/UsiJsBr5eKsWm+wwE0Sp/5b
	eND30zXVDLVI86YWdRByzesIYPkuRfUVJq2WpcCF4m3I409XTEEGRvE+7d/bLScsgoERR2
	1eKyfWj0pBrYvU60zC3lxOpHFb5wcAk=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-577-aP6HkEjGP7WxSQ2A0Oj1vA-1; Thu, 17 Dec 2026 14:04:25 +0000
X-MC-Unique: aP6HkEjGP7WxSQ2A0Oj1vA-1
X-Mimecast-MFC-AGG-ID: aP6HkEjGP7WxSQ2A0Oj1vA_1797516264
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4dddb4066baso842097f8f.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797516264; x=1798121064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
        b=gbUP5LQw+gfePK7Xt6vZiJ+i4ZQXjht4BKwdX/EZRUmn9gjg6EneC7N5LM9+/IGBxx
         nT8dNtNR8dyF0R+IqIXDd6n0CriOkXQj3XtyoKcqtkHSG3nRguf3r1piMUDEiBNIgyJn
         t66GRTdUkVLoyPC3OUQYBkRQ20XhtjPL9kG0tQfjXoQam20yE+YKd1lDOH+PfPjzOz+i
         NoeVlRtfBwShu/pXHJw9BJt3TxAgp8kJWMH+GSTkE7rbj1WTOZTKx1FUUoag0blZZJz3
         CWzsmnpJ9soYbImQrU8lmPF5psgj+6NKv7Hn8wVQWpBVRE53lRUS0UCeW6wJfMsHq3PA
         MZ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516264; x=1798121064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LEzBgLBYLib7FOMmlT70Vibz8XCXa1QcjKFG8xSzf/c=;
        b=udzKI9Ejp3c0YcJotRtsjkMNCQnKWxLOF2+xvvy36jF7ZDoWtwwD3HC3iQoB+LtSzN
         XR87yTKuzWnt677RPhHYCdHmpUNIk4wJMAaLnSinUNR+s/mD1Wrf0UkHrjNpJmNeI1aD
         nYz0UtCyZJDAs5mvps6vqX+qeghs1Jtgy00XRBPOSPgxj+J4EGe2erwRp418Df4ouFsp
         1iri4BFbwtZLFmXWaqhiaIb8sNH/bjAKPJ2OrCpqNi6rajM1GKTVYIzbhRLSsGvj45R5
         BTi3NRHCHlcL4/6CdBNgA36LJORt2aCQXgMhCycwtkx6SqZ6Iist3b4YohABJ47ZkoIl
         fL8g==
X-Forwarded-Encrypted: i=1; AL+hErHB5kMRrxOmXTpnttZiCZxH7lUbNvUtez3ixcvmjT7PrSB3/0+aL4UJAfdc+k5NA60RIKjYPXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKneOM7lUx5AFUdBdxf1Nd2gaoenBomMeTZkjccrRMspCF69Au
	O1omYkCJxFrMzS58gGud8waiEIBpr9TfGH8D8bslNoEEAZ7p0XjdHQx59NmKsCWW4OEj19TAJqO
	dQoscdU/UxGpTYXfPa2nI08BCaaz1+1n14ToFPYzMR7m5edvj9Z28+XZ/ScdnU17Lxg==
X-Gm-Gg: AZFdTZcUv62hXMN465gHVV7qiNA9soXRms7AslP9ymw3gbus1QnJDz8pXKiDZ5IIk+D
	A0K+ZGnXcVET1TJBUGEhWoiga2sNgr8CtKjBTe0HgWLx16kUyOwZ/wJzbRsSbrY2U1UniEF+f8P
	t9DeJcN17jWvEOnmOUB972wZdX92oUnSoLOQshV/NlZB6BhE0ML44LhCpt1Wlt9AHDfIdsjNrW8
	Qe5vEGspyp4w0BGf9uI0U4PGepd5yMf91akEXMYIj4Ab7AmLx3TWbyg3iWtHeej5PEWoiKb1Gh6
	iyXs3U8O7R8J1bRaAPUyGoMsu+JMlKJc9kbB0LpoPxVLw85+Vsta4iTH5gTXVzfDII8GcIMWQY0
	wjX1shoBvew2AjvZiuL4BXKdvGgDfT74+JDe8UNsRILEoQzyDDAq1FRPWlpYzVaW7xhaeyxDU+H
	8yXpZViAW+uRXHTEGtIbpJ2EXDcX//co/zKaxqRUPwmIUSi0OPwV79FGM=
X-Received: by 2002:a05:6000:e83:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4eb8483b286mr5935778f8f.16.1797516263982;
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
X-Received: by 2002:a05:6000:e83:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4eb8483b286mr5935720f8f.16.1797516263513;
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm2268922f8f.57.2026.12.17.06.04.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:04:23 -0800 (PST)
Message-ID: <ba35ff52-1fb5-472c-99ca-d91f2e029a49@redhat.com>
Date: Thu, 17 Dec 2026 15:04:21 +0100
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
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, tariqt@nvidia.com, eranbe@nvidia.com,
 jiri@resnulli.us, adrianox@gmail.com, stable@vger.kernel.org
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org>
 <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
 <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAM0EoM=0POQh_NrWF7R4No_NSqR1r3XZqSz73OFYRavirQ59WQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 14:25, Jamal Hadi Salim wrote:
> On Thu, Dec 17, 2026 at 6:34 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>> issue(s) to consider.
>>>
>>> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>>>
>>> If you believe none of the issues are legitimate, please reply to each
>>> issue of Medium severity or higher and explain why the AI is wrong.
>>> If any of them are legitimate and you plan to respin, please let patchwork
>>> know by including "pw-bot: cr" as a separate line at the end of your reply
>>> (one such reply per series is enough).
>>>
>>> - [Medium] The rollback notification in `netif_change_tx_queue_len()`
>>>     (net/core/dev.c:10237) ignores its return value.
>>> - [Low] The re-notification is added on the shared `err_rollback` label
>>>     in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on both…
>>
>> I think both the above should be addressed; the `low` one using separate
>> rollback labels, and the `mid` one adding the mentioned warn.
> 
> Not sure how the scripts missed this sashiko message.
> 
> The low is actually asking for a commit message change (unless i
> missed something)?

It suggests a commit  message change, but I think that avoiding the
notification when reaching the rollback due to failed 1st notification
would be cleaner.

> On the medium:
> I would argue it is a best-effort rollback - even before this patch
> listeners were never told about the rollback at all. Re-notifying and
> reacting to that would be very invasive, for example
> tun/macvtap/ipvtap will have to allocate new rings again when already
> under memory pressure (which triggered this failure in the first
> place).
> 
> Would the following suffice (+ shows the patch changes)?
> 
>      err_rollback:
>                  netdev_err(dev, "refused to change device tx_queue_len\n");
>                  WRITE_ONCE(dev->tx_queue_len, orig_len);
>              +    if
> (notifier_to_errno(call_netdevice_notifiers(NETDEV_CHANGE_TX_QUEUE_LEN,
> dev)))
>              +          netdev_warn(dev, "tx_queue_len rollback
> notification failed\n");
>              +   return res;
To me, yes.

/P
