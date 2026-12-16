Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410649;
	b=xf8MY+C4fSMDWDcQXngjBv4l1p7RUiMiLYk/Pv2LUSZtmYFLcsGozCYLispmIXkh8DdO
	 fs8Vrm1RJVmoN+ARwolgWpkGSFAUSfxnudnppR/OCpfPjYPOUzHhppNBWc6jsElu8jJuo
	 PZnaIfkFhV5hymde2ZVpnicbI8JmZXjisnAElt2BfBXacDHeLGBVbP9ty7/O3L0IfuxXc
	 DCrOfjeuWHMDTfIythVfIzM3wQ7gusL5yXMgxiJNbWwYwPJC3mpMtWFt6wxUisOPvicrR
	 LP2T1Almuyb10UPm81uaNmHuZmPQUcn/6g6PH5374S0zbehpdBePPIXiQKefMs2QnhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tPdx6uSbGvpd7zTnB/a71XDDYr8RiIN+dS37750vot4=;
	b=Zk1LQmbTJdU4DYOu/dX9WscFzj2AKy7JBAzQtdLsCfA4aZX4CZ2IQORijKEJ/SwRkjcJ
	 y0IOmH/0W6+A3PR21PDbU0bKZ6bQ9t0Pzv1YWUwow92Or0feDV7nP7tICP5D4pN4jD6OY
	 LdI9W+e6bpCJUQpz9K4EbYHC2CYvwKGy5lDZM6Nx6Y5d87XMO3/ceXQ17l0XWuVpLNabN
	 FA2AtdqSVcz1ZybYGCLAjPPJCjYfRqQI3V/xApxmIcdbcLuoZj3sPW8/cXNS/gG0XHfAc
	 5iLa+rXY3Zife+XZ/S2AmxiiH/6iRh8L5QTc3lxc/N12KpAlINJiWPcijxSphr0Hg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDAgiCnG;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74277606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74277606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDAgiCnG
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4031951eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 00:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410649; x=1798015449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tPdx6uSbGvpd7zTnB/a71XDDYr8RiIN+dS37750vot4=;
        b=iDAgiCnGpl7CK54RMcWvALQW+Uo4OCqHgcbKZmjcMLobM7MRfGy0cTB3tRlu8AhAZu
         k96yg6a+qO1tIbrizp4a/en3g3HoNyW0TMoGWViM2y7GQl4kcpYYwEdT9L50ozJRh74e
         bTks62PeIiJYgeTJypvLMoNO9eBE1fBkWlqmP1FY47b8JUDkMKeChDHbBhhXvJOfhq1O
         YZ6g/waAt4glcTcYPF/03EeAvx+z04fqaFWJQxETIjjrbWp9L5N9yWd5DojqE//8JAZA
         jxLw2r+5QrZHZCpDoDr1sLkeqlqxQyLOLon5Z4G6U/ZZyz23u6w3bZF3a0sJzvZCZlal
         RLhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410649; x=1798015449;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPdx6uSbGvpd7zTnB/a71XDDYr8RiIN+dS37750vot4=;
        b=ukhb1DpVzAnbiFjERdyr3jk0+4/ZNR7JPXjnGgNwYO8hpm6rdMj/JVEhH9rDhBWbmm
         NooaJk8Go/SQaw/fqMtlS2wo/Vsj3/a9t4FCNn8RHyrnyRB6SWHGo7t+f8RrEyY4qdcR
         yl+uLBujaQept6DpyNOjcWoG+ti8Smg5W9RiKnkn3nBwYkUDR+ZSja4bhQLju+JbyJAy
         vcwHKg1HkfCQvwkF9WoCSUTi+zjEgFLcVrD5A61Ym4yWVogeRFQSA7jtbZArIicRhirc
         5FJd1lCUO6gJV/szxZ5bbhydhEpr8kkNYAR7+Om1Jg6nd71oESFqfB9MLQmIMCCkDVID
         kPIQ==
X-Gm-Message-State: AB4q+uFXHwbp2tX3e7aNv+2II3xxIKhOGD6DwivMe7m8ZZUJ7ukwRCQN
	aACtCpsfgTspCdP5yWrbQTvJiDUQEaKgdmlu4aPLkve7YEUY/qT4wxdJ
X-Gm-Gg: AZFdTZc9Sjl1H5W9VOV1N1mWCIiKvx3MTnhv6eXV9bKJfR2dJ9wduUXybobWHSL2UiJ
	FCCvMvX65Dpczf1DZBlfTuusT0FvrD+Q7hHhO9S0Edf+zA2ErrGTL/3zRq1WKjemN/oNNz0LCev
	1hdHtq2hN6lmwA+oA/A/33KK89w8oaVbLvSB8FAaV6VIrZ+SXm26SgY7TuyWpjK1Cx/VMF+VkWJ
	oLlpKtIMuUBiLTKJdwqHRJynPB/LrLtdhoMMhS3T91VkHztqesqyDQXXSp8YsdwBki0NVluT4MH
	K9d1O+I9Lcyw6tGaIcltiNBJYOvjQ2fAKgYyym49IY5vO+uulSIc2DDVVZHE3q6NWNJA9aDHRqM
	owiOtxMFRjDXMIEJq/6CFljqkW2rkfxBuxXU71GF0Z/roCaa/zRgzqmzuH7prp37QrNMwqXlRwP
	QI0EfNV+JKHlwQAGMiQHYzl+LEI3eNUni/J5TTsGqF2OE/XeGwyFw/gx0FURLfcoUw8tlJ4bVEY
	do4tzwa9fPr5YPYPXrRQfMMysivqdtcbOtVThZHdZXdBkYvL69MLHlCH5Ens0GRU9bRVOiwhGbR
	W6zeoJvO179pXPvHRHjmZjeJWjlebnNz+kEUE/0nF/ysZR6MbQ==
X-Received: by 2002:a05:701a:cc60:20b0:1b6:195b:e772 with SMTP id a92af1059eb24-1b8edb0d84fmr1518357c88.22.1797410648420;
        Wed, 16 Dec 2026 00:44:08 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm9356635c88.8.2026.12.16.00.44.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:44:08 -0800 (PST)
Message-ID: <570e250d-cc98-4b43-94f3-50e6c112789c@gmail.com>
Date: Wed, 16 Dec 2026 17:44:02 +0900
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
Subject: Re: [PATCH net] vxlan: fix NULL deref when joining a group without a
 socket
To: Fernando Fernandez Mancera <fmancera@suse.de>,
 Jiri Benc <jbenc@redhat.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
 Antonio Quartulli <antonio@openvpn.net>, Wen Gu <guwen@linux.alibaba.com>
References: <b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com>
 <b3682f3b-f895-4843-815f-7f8a09530ba3@suse.de>
 <20260930080353.0ccae75b@griffin>
 <ebcfbfae-7bac-459c-ac2c-2a5ce2a39aa1@suse.de>
From: Wentao Luo <luowentao077@gmail.com>
In-Reply-To: <ebcfbfae-7bac-459c-ac2c-2a5ce2a39aa1@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/9/30 at 19:07 Fernando Fernandez Mancera wrote:
> On 9/30/26 8:03 AM, Jiri Benc wrote:
>> On Tue, 29 Sep 2026 17:27:01 +0200, Fernando Fernandez Mancera wrote:
>>> On 9/29/26 2:22 PM, Wentao Luo wrote:
>>>> vxlan_sock_add() ignores -EAFNOSUPPORT when creating the IPv6 socket
>>>> of a metadata device, so the device can come up with vn6_sock NULL
>>>> after ipv6.disable=1. A later IPv6 multicast join still uses that
>>>> socket. vxlan_igmp_join() dereferences it and oopses.
>>>>
>>>> This was observed on an external vnifilter device by adding an IPv6
>>>> group while the device was up:
>>>>
>>>>     BUG: KASAN: null-ptr-deref in vxlan_igmp_join+0xb8/0x18c
>>>>     Read of size 8 at addr 0000000000000010 by task bridge/729
>>>>     Call trace:
>>>>      show_stack+0x18/0x24 (C)
>>>>      dump_stack_lvl+0x78/0x90
>>>>      print_report+0x468/0x5cc
>>>>      kasan_report+0xa4/0xf0
>>>>      __asan_load8+0x7c/0xd0
>>>>      vxlan_igmp_join+0xb8/0x18c
>>>>      vxlan_vni_update_group+0x2b4/0x390
>>>>      vxlan_process_vni_filter+0xfe0/0x1750
>>>>      vxlan_vnifilter_process+0x218/0x270
>>>>      rtnetlink_rcv_msg+0x1ec/0x514
>>>>      netlink_rcv_skb+0xc0/0x1f0
>>>>      rtnetlink_rcv+0x18/0x24
>>>>      netlink_unicast+0x4b8/0x558
>>>>      netlink_sendmsg+0x2b8/0x584
>>>>      ...
>>>>
>>>> Return -EAFNOSUPPORT from vxlan_igmp_join() and vxlan_igmp_leave()
>>>> when the address family has no socket. The same leave path runs while
>>>> rolling back a failed join.
>>>>
>>>> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module
>>>> parameter")
>>
>> While I've introduced my share of bugs over the years, this one is not
>> introduced by my commit. Commit d074bf960044 specifically checks for
>> the metadata mode and leaves the ipv6 socket as NULL only in the
>> metadata mode. In the metadata mode, there's no multicast and the
>> vxlan_igmp_* functions are never reached. This was introduced by a
>> different commit.
>>
>> With the current commit message:
>>
>> Nacked-by: Jiri Benc <jbenc@redhat.com>
>>
>> Please find the real cause, fix the Fixes header and resubmit.
>>
> 
> That is fair, thanks Jiri. I didn't realize when commit d074bf960044 was 
> written, metadata mode did not support multicast. It seems the real 
> Fixes header should be:
> 
> Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata 
> device")

At d074bf960044, "external group ff05::1" was already accepted without
vnifilter: before it, vxlan_sock_add() failed with -EAFNOSUPPORT; with
it, vxlan_sock_add() returned 0 (vn6_sock == NULL) and vxlan_open()
immediately called vxlan_igmp_join() and crashed.

v1 was misleading by only showing the vnifilter splat, and f9c4bb0b245c
would miss older stable trees. Unless Jiri objects, I will keep
Fixes: d074bf960044 and rewrite v2's commit message around vxlan_open().

Thanks!
