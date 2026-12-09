Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802687;
	b=rVbnll6IWdyPEZdFzyALTpf+Q0EecBwAAH3oaTY27kiEfUbC+fZbwkJFxbmNEdOPC3Bc
	 AQNPVwcI+B7emqPOgzpMgrb7O72Kq9L3WOZUWbVAQW5Yh3fgD8DHsNlZ2RbjrthMaeBBa
	 7ZRt5S2pCzQNphSZUophOwCYKOcYcg/xXIF9agMnjwUDNP2XNCTb9KQs28Zm2AyW0DVuJ
	 qbFi+x4myZynwqAev7cSYtg5qTpbCAmlAKLod09tf/NHLMJ4B2ZOnmi7A+J3KcrFbaUJp
	 yq71F0IA8b1C5CJE/1Qc4//Lb7B0EaWZzov59nfi+JLK2kTiCuJ0wotLdnudbP2UeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802687;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
	b=0lXw72zmohFKPQed9BcbfIIAkapSMUCBZL102N4GFWn3TBGu00IDEiOVTZpK3PLjCyMW
	 zUXK2lDoiTElZ+Xyf4PjYHpuy+ZJ9Fc5vXWvT+EH4oFXIlI/bQYuPyX9P5Zb+E3QbhRR7
	 MkPhsu80GQy0xOnYpCRZErQjqLhVgC+U0cR5cbeFgNLn7ZnvAPD3Un7P5nopoKcvHaaod
	 mDWk3FlW9qzZDEvIltqXPastYTZLy453R6Mab1aCqBPHJzfqB1q56GQ+FDhzZjYouJS1w
	 7gzLWELWbUqS0hdR/e6Nap5/H1IWrLhOIXxIzbg0UmLNuQKMeEewtRaV28k9uVMRWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SccH+JGb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EZAaRv6x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64483606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 07:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64483606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SccH+JGb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EZAaRv6x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796802687;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
	b=SccH+JGbmWYkg0utbItDrGyicc1UXBAp3AICkTKqTMj3uZrAysuEILfWsGo3dvsKVp5QPQ
	LaVyPk+8cjBqqPgB6GEtAQEFIYkQ5e7kafAp60kiZX9s2oHmLVYU2JC6izfM6gY1LC6H7i
	4G5Gj51CkcWYQbPpIyjjYomJVqWWiPc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-473-nKVGgYTVOzWk5DVJyoqTDA-1; Wed, 9 Dec 2026 07:51:19 +0000
X-MC-Unique: nKVGgYTVOzWk5DVJyoqTDA-1
X-Mimecast-MFC-AGG-ID: nKVGgYTVOzWk5DVJyoqTDA_1796802678
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so584440f8f.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 23:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796802678; x=1797407478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
        b=EZAaRv6xe63gBYrjrv2/OfrS0iVPIlNIsd166DKefLZoxGDYpTYwgwrdWlgsIv3+Hy
         PS/V0pMMfsd66VxsPtf0Y/V1OX5VSOjQmqrpUE+nAg1AU9o2L37tvDiITAYsucw2o8mz
         OW6HEmM7UeUAXdN2NYWjZ7eUMH3gj4y8LEzBwE2Os2UkWsF8IwyvUVlUwb/Awsa/U081
         idgCqmtZUKUxA6YGSnFnKo5cM4U6m+k5E2ktuRPgWO/7LaYRhQSW2JCZmXcdxYP4by5C
         jWQ6XGEBmrXbIouF10ysq6q7UJ792ANBLvhAPJDmAWzJdhWFIHMp2esY52v1waaHrp/T
         gXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802678; x=1797407478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aGrL5eH1S3Xnj9V3X94kfXMHh1clFn6VQuTacvZ12eM=;
        b=qvJyV+tqJbS1/5huiONyvupzGJKvZl4Sk7ObxKQQebWfg79cvn8W0vav73mTroBt8n
         IzVlrPtAixKlF+gQ7FvQ8jMFYXthNwSTjdwr+JYQnVzCgt7xlfw1/ek6KcrlPr2Kpwm1
         /SHEQr0n7gei2MEkrW2pz+eH1zb5F4nNwuK9Hz+98aXaO5GhNIvycYwhVt+Dp/zkDPvr
         qnXSEj+T+W8bo+qfLbw1xZUN4f+WMrjYqf85Ts6p48Bjal/0xiVVHzqmXm/ohj1nSnd+
         vLEGIrqZx0rZACe18aUya2muHPJEQv8aEVTiN14Po+J8TlTc/CvHEGGnuUjhBkt/gazK
         wsEw==
X-Forwarded-Encrypted: i=1; AL+hErG+fEzvfQ+i/tfJDSOjz2UWJOUoFdqSR5PA9laG+IyYj6SZZQ9XpqyuUmCzoKCsw19U2eY4dUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIlvdeibHhgu3gcLVTjU4bT6JuOxT/DY5vY/OPB+H03p/bne3U
	VHUqL70eDsKZRiSZNSYaAL4KqocXa2Mw9fIj/gVp1cCjF7rmf1qVKwYqNvt1WOC/eqldV41Q50R
	4cfIW3pzKu1kwnwsnbsaeAX1kaKQlYRyeOEWxXrXbRo6kZM++ih7cv/1gdg==
X-Gm-Gg: AZFdTZckvetFXFRxeALvpo86Qu8OfdHAEu3eTtWct0YXOgtSHOGQltrk2lC+j22Zahp
	xd0RLLmiOWcFvlwg0SMS5BEea/IEAqRjVhpbmH3Rn02P/lY/5ohbUNXbrQ30ckCfwJs4z4V84jb
	l+XoLYagplsorjnkOPbADdLDNitynAnhUeiAxPgjBCpSfObWP5YoA7ZT9aQVUXYi7PXVJN+R+7y
	Bmo9WGP+KDQOCEoK48+KjiybfEgb5/h0GXmT0zKbwXxZsvb5imVnf+cbUb5qRE74PWKxsVj1+gR
	Ordis04h342NaX0eOqWwVVCI3p+NoISRfxDgfbsLbuiJueCOfnCPXhnSywMyweMXMEyFvKoq7YJ
	loNYWyUkZhheGxN6WR2UsDltFKUhjfm4NS7TUfG0Zz9oc1VzTqK8HiYNx8rbXIlI0JMk2vTpBUx
	jG+r8ZDRlX4o7Rv2kJAl681fcEyPCNrz4f7eaqgefg/wU=
X-Received: by 2002:a05:6000:288b:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e04888e953mr3344871f8f.31.1796802678400;
        Tue, 08 Dec 2026 23:51:18 -0800 (PST)
X-Received: by 2002:a05:6000:288b:b0:4a8:eed3:760 with SMTP id ffacd0b85a97d-4e04888e953mr3344831f8f.31.1796802677962;
        Tue, 08 Dec 2026 23:51:17 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm4705532f8f.38.2026.12.08.23.51.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:51:17 -0800 (PST)
Message-ID: <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Date: Wed, 9 Dec 2026 08:51:16 +0100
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
Subject: Re: [GIT PULL] bluetooth 2026-12-07
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
 <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Tue, Dec 8, 2026 at 3:33 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
>>> The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:
>>>
>>>     Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)
>>
>> It looks like there is something off? I already pulled 2026-11-30:
> 
> I guess this is just because I didn't update my local reference to
> net/main, but you can see below it is not included again in the list
> of changes.
> 
>> https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.git-patchwork-notify@kernel.org/
>>
>> but it's included here. I guess git pull will handle that just fine,
>> but sounds a bit strange?
>>
>> Also this is quite large for rc7, is there anything that could be
>> postponed to net-next? i.e. lowpan issues present from day 1 and
>> triggered at device removal time could be candidates for that.
> 
> Yeah, well I included every patch with a Fixes tag. We could drop some
> or skip them and include them in the net-next branch, which I should
> be sending next.

I think it would be helpful it you could. If you can do that soon we
should still be able to hit tomorrow net PR.

>> Finally 'Assisted-by' tags are not required anymore and should be
>> actually be stripped. Definitely not a blocker, to be considered
>> only if this is going to be slimmed down.
> 
> Well I didn't bother removing them, so the question is: shall we
> reject them on the basis that 'Assisted-by' is no longer used? I
> believe that can be useful because I can adjust my response depending
> on whether the user is using AI tools or not. For example, I can
> decide whether to explain Sashiko's findings or just paste the Sashiko
> link without further explanation if the user is using AI tools.
Rejecting the patch entirely for such tag looks a bit too much, and
would probably cause more overhead.

I personally strip such tag when applying the patches. The script I use
defaults to edit the current patch commit message before applying it
locally, so it's pretty straight-forward - unless I forgot :-P

Thanks,

Paolo
