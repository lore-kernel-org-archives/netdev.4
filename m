Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248262;
	b=Jk6ga9KOVhQy8ebvZICBnhi+JPJZ0+Z+3HX2J7FfK13wrJsPRw/4rjNqQnSwAd06HzN8
	 6usQEzXGOE9HfQfyt+ahVMA2gEtRr61ZVibcyvrvPjchHSO5ux+LeR8HFd1yrTuyKcLBj
	 E6O9npCZT9xcXTRF7nJJw/DNE0L3Z40g1RUmIkSAl1enBw3Sw1Ksd+9ERtswyosGA8fWh
	 1WK/+kQR0N5z+faA1Ksaiqa0HeK4dgfA3JxHhK59RX0FtfBCtZWZASfPoXGaDgaIkbf0l
	 3WOWf9cLrGu+ClTEacsbBhdc4SG+Xkl6YpjUVP2dHBdHjDLj56m1UFGROcBED/Et+iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248262;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wPh+94e9hQgr1MOZwLbRJ5qWOHuAHVE59lte/RvCsqQ=;
	b=GP0paLRismL613reH2jkA8oh1yWgTgXCfNTBa7XxfUehbjoLIhl0jr4PJ8ZYrnJAR0W+
	 W+J/LbwdIG92ZiboZwrleQfC1hkGzJoyIDNavtLfaCjrf7OSEZdYBLP82lAmwfbalwEwS
	 O6yNMVFJD8p0Uvk/2I18dys9ypJ7LkExm6bCJwe6fUnCyuB0Vt5OC3pD22HQVXx2dQyGz
	 uOeR46xS90E0SwCbMYPZ3KLkdLNBlRyJxz6UW+0NTaKCx1EbAHOmIvj+kXMK4pQM2zFM/
	 Z3GRTkMAuu6b7qoSLWaGx11PqboDCpykjcdvX44rK6CmpBfecEpJQdYQVvILSJN3iKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RfkCNrly;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=uGTObopg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B778F606A33F
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B778F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RfkCNrly;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=uGTObopg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797248260;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPh+94e9hQgr1MOZwLbRJ5qWOHuAHVE59lte/RvCsqQ=;
	b=RfkCNrlyX50bkOTbWxL8wXYe/ZsmaQN7pBVjwDTxIc575Z+2BsX1iTKPtE21SrdwomuVyM
	QlH1y2ulgC3TJ7JkevNWwzMGchXi5HzPc1OdpSB9KHeIkLRKWFsklr5k5sm7DCC9TYpyUB
	fmZJwGx1bPwv4eg21KgenZNf8tMUw7k=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-711-25GzlgMKPYWrxo_aM2nLIQ-1; Mon, 14 Dec 2026 11:37:39 +0000
X-MC-Unique: 25GzlgMKPYWrxo_aM2nLIQ-1
X-Mimecast-MFC-AGG-ID: 25GzlgMKPYWrxo_aM2nLIQ_1797248258
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso25753825e9.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797248258; x=1797853058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPh+94e9hQgr1MOZwLbRJ5qWOHuAHVE59lte/RvCsqQ=;
        b=uGTObopgdLrBWoAJi8a/TbIeQWTr/THP9gyzidjD+4TMQdgefGelKjjpaczQi5chHm
         10JbPd+3BGydru2CxzHcPwDDbm7fP81KHjwzQSzJ8waRDb5LDhPhHEzl+HLwA7uzvMoD
         CYLpzk5qIKCb97JvoKP/d2Xp7IM9eZgoLuiotvY/YeAooIrfehf55duWd2r6YqnoDF3L
         7k9ObKtlsXK9sSMYY0bMHbWl402KNwUvbPAb+PI8XaWflum5/hPSBjM+ip6H9HuWMrs1
         uqI58yx91rYysH8ZfkTwFcpEPPEQYaHXa2QYbAbxJQfkI3wrl7NvEQtMAT59Nu5+ozN8
         npzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248258; x=1797853058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPh+94e9hQgr1MOZwLbRJ5qWOHuAHVE59lte/RvCsqQ=;
        b=opLp682oWkQzv4eenPwiSxVg8gyPOvYtQPamCf/RLe03n/gc8ZmYYRKXhGwLKJ8Buk
         sWyULeM9SwHcYRGsZvg88XNDdUUI6liaCRVXnAlWDrlzQCWNSiIvQWz1NN56RpCDDOi6
         mmYLDKGFCvRbjHJVE3iX2DVYrF60+bfF1CluJHoDyO30blhzFIOf7ohOiLjRNCxIipLN
         EDDPQ49nsKiWUphrrH8rxvW4kS3aYGjz9AJ1NDLvJnm5vPPN/K8tBnrB6tytj3JWaiSc
         1KkDZm23nGsh9zQWNWncstnMrnrpHGi8YZHPLlwdYkt01XkmFlfOnx+y/JTDtLDFYqBd
         BA2g==
X-Forwarded-Encrypted: i=1; AL+hErGPJ49G4Eae9+9WDnnNt7P61wUgZmoKQBN8kXmuxr+w5D+POPWme2VuIlsDn+JOQwunL9aDbIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/e5WfAURWT8lNZ3D+cpM9j2t5yAa0eunKUHNDdg511PKmjy8n
	3e1Z3Jm1w0VCOty/eQ/RSCZOgRDu5VUwuwPnyxt2YKEiI/9/xydkQQjx0T2yo3Bx7NJ2i8Y4hSM
	teoejYDnHyCeJfDxspXKuOc3XC+8ZbgbpLeVw7N4EMjuR7jefeAIcbJeFqA==
X-Gm-Gg: AZFdTZfL9FpF5H6V14bUGAM1O+KdNivP7d+Qnks3gTX7ks56WSWGJoyZENRCzI1wabg
	zd14da5CDPh24lU/+ea2g6041GplhfWvcPUyEoze2C9kY7j746gdRT0Pi6dj6cxWNsQqjxDegLd
	qcvIb79jjvrBeduKahSujx1U0KYVUaaGsqnHwdKTQ8DzHi9xFpx7c9lyavUY3F+KdthtoRSkj46
	FLWgdqb8XM3zIRoiAEAny37cTm+5wX6Tww1AhCEVwWTi79DGSfT/WWUg5rm9I/bix3NAG8GvDli
	Ptgi0fFP/cH/r0W71ZBjW2+DRDrO6FsuVt5Q4aNPoVYhO42C/ogB9I63gV7HHdMrwnfYNpXkuSY
	wl/MLS60wKq0A9IXcaOa/QVS2SfY0HozfxIQA4pNavHlZCsCDiPNa0YoaCoVP2BPJOETQnrDD5i
	9tyHdVqY55vQ+VIEppFVqdL5CdxHCbd8wTjoqRZloLqPaX
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr116446145e9.26.1797248257933;
        Mon, 14 Dec 2026 03:37:37 -0800 (PST)
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr116445395e9.26.1797248257411;
        Mon, 14 Dec 2026 03:37:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm97950255e9.2.2026.12.14.03.37.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:37:37 -0800 (PST)
Message-ID: <4a7cf000-d3da-44cf-a46b-19b9cd4559dc@redhat.com>
Date: Mon, 14 Dec 2026 12:37:35 +0100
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
Subject: Re: [PATCH net] cxgb: cancel MAC statistics delayed work
 synchronously
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Scott Bardone <sbardone@chelsio.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Andrew Morton <akpm@osdl.org>,
 netdev@vger.kernel.org, Christoph Lameter <christoph@graphe.net>,
 Eric Dumazet <edumazet@kernel.org>, Tina Yang <tinay@chelsio.com>,
 Krzysztof Kozlowski <krzk@kernel.org>
References: <20261210080415.5032-1-yuanfuxie@stu.pku.edu.cn>
 <20261214-stalwart-nice-kingfisher-23deab@quoll>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261214-stalwart-nice-kingfisher-23deab@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 10:08, Krzysztof Kozlowski wrote:
> 
> On Thu, 10 Dec 2026 16:04:14 +0800, Yuanfu Xie wrote:
>> mac_stats_task() calls p->mac->ops->statistics_update() and reads
>> adapter->regs while running outside adapter->work_lock; it only takes
>> work_lock afterwards to decide whether to reschedule itself.
>> cxgb_close() clears open_device_map, locks and immediately unlocks
>> work_lock "to sync with update task", and then calls
>> cancel_mac_stats_update(), which uses the non-synchronous
>> cancel_delayed_work(). Neither the brief lock nor the non-synchronous
>> cancel waits for a mac_stats_task() that is already running.
>>
>> Removing the device reaches this path through remove_one(), which
>> calls unregister_netdev() on each registered port and thereby
>> cxgb_close(), and then goes on to free the software state with
>> t1_free_sw_modules(), unmap adapter->regs with iounmap(), and release
>> the net devices with free_netdev(). A statistics task that was already
>> running when the last open port closed keeps dereferencing the freed
>> objects: KASAN reports a slab-use-after-free in the work, followed by
>> an oops from a page fault on the already unmapped adapter->regs in
>> __t1_tpi_read().
>>
>> Found by a static analysis of remove() ordering in network drivers.
>>
>> Confirmed in QEMU on a KASAN kernel with the unmodified driver bound
>> to an emulated PCI device. Reproducing it required a kprobe stalling
>> the statistics work in t1_tpi_read() for 10 seconds to widen the
>> window; the kernel and the driver sources were not modified.
>>
>>    BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
>>    Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
>>    Workqueue: events mac_stats_task [cxgb]
>>    Call Trace:
>>     t1_tpi_read+0x28/0x50 [cxgb]
>>     pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
>>     mac_stats_task+0xd6/0x170 [cxgb]
>>     process_one_work+0x5a7/0xcf0
>> 	...
>>    Freed by task 114:
>>     kfree+0x324/0x510
>>     device_release+0x75/0x100
>>     kobject_put+0xad/0x120
>>     remove_one+0x111/0x180 [cxgb]
>>     unbind_store+0xb1/0xc0
>>
>> Use cancel_delayed_work_sync() in cancel_mac_stats_update() so that
>> close waits for an in-flight statistics task before remove_one() frees
>> what the task touches. The only caller runs in process context in
>> cxgb_close(), so sleeping there is fine. No other behavior changes.
>>
>> Fixes: 8199d3a79c22 ("[PATCH] A new 10GB Ethernet Driver by Chelsio Communications")
>> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
>> ---
>> Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a KASAN and
>> lockdep enabled kernel. The cxgb driver was built unmodified
>> out-of-tree from the in-tree sources. A usb-ehci PCI device serves as
>> the stand-in device and is bound to cxgb via driver_override. A stub
>> module supplies the probe-time environment the stand-in lacks (board
>> revision and VPD EEPROM reads) and installs kprobes: one clears the
>> 900-second statistics reschedule delay so the work actually runs
>> during the test, and one on t1_tpi_read() stalls each statistics
>> iteration mid-flight for 10 seconds to widen the removal window.
>>
>> With the unpatched module, unbinding the device during an in-flight
>> statistics iteration reproduced the bug in 3 of 5 runs with the same
>> script and module; in the other 2 runs no crash signature appeared.
>> In the hits, KASAN reports a slab-use-after-free in mac_stats_task,
>> followed by an oops from a page fault on the unmapped adapter->regs
>> in __t1_tpi_read; the excerpt below is from one of those runs. In one
>> complete run with the patched module and the same test script, the
>> run finished with no KASAN, BUG or Oops signature:
>> cancel_delayed_work_sync() waits for the in-flight worker inside
>> close. Probe, bringing the interface up, statistics iterations and
>> unbind all proceed as before. No real Chelsio hardware was involved
>> and the kernel selftests were not run. The patch applies cleanly and
>> checkpatch.pl --strict reports no errors or warnings.
>>
>> A reproducer is available privately on request.
>>
>> [   31.760716] BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x31/0x40
>> [   31.760726] Read of size 1 at addr ffff888008a812d8 by task kworker/0:0/10
>> [   31.760750] Workqueue: events mac_stats_task [cxgb]
>> [   31.760772] Call Trace:
>> [   31.760868]  t1_tpi_read+0x28/0x50 [cxgb]
>> [   31.760889]  pm3393_update_statistics+0x12ec/0x13e0 [cxgb]
>> [   31.760945]  mac_stats_task+0xd6/0x170 [cxgb]
>> [   31.760964]  process_one_work+0x5a7/0xcf0
>> 	...
>> [   31.761218] Freed by task 114:
>> [   31.761238]  kfree+0x324/0x510
>> [   31.761243]  device_release+0x75/0x100
>> [   31.761249]  kobject_put+0xad/0x120
>> [   31.761254]  remove_one+0x111/0x180 [cxgb]
>> [   31.761279]  unbind_store+0xb1/0xc0
>> 	...
>> [   31.761538] BUG: unable to handle page fault for address: ffffc900000b1280
>> [   31.948288] #PF: supervisor write access in kernel mode
>> [   31.953015] Oops: Oops: 0002 [#1] SMP KASAN NOPTI
>> [   31.963147] RIP: 0010:__t1_tpi_read+0x20/0xd0 [cxgb]
>> ---
>>   drivers/net/ethernet/chelsio/cxgb/cxgb2.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
> 
> You sent multiple independent patches, to multiple independent
> subsystems. The amount of these patches clearly suggest this was
> AI generated and most likely not tested.
> 
> More importantly, you sent all this work without properly organizing
> relevant patches into patchsets. This makes reviewing difficult
> and might cause multiple reviewers to address the same issue.
> Replying to the entire set is impossible and requires handling each
> patch independently, instead of applying or discarding the set.
> Maintainers also won't see the bigger picture of your work. Quite
> worrying.
> 
> Please read kernel documentation BEFORE posting more work. It will
> explain you how to identify subsystems, how to organize your work per
> subsystem (so a patchset grouping multiple patches with a short cover
> letter), how to document the issue discovery method and what was
> or was not tested.
> 
> It looks like you are doing the same approach as infamous last try from vulab.
> To remind: some maintainers marked everything from vulab as spam. Lesson to
> learn for you (my expectation was that you should NOT repeat known and obvious
> mistakes, but clearly doing any homework before posting thousands of emails is
> too much to ask).
Let me re-inforce the above. You have currently ~35 in-flight
patches targeting the 'net' tree. Such a thing grossly violate the
netdev policies:

https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L460

I'm leaving the 15 older patches in PW, and setting the rest to
'changes requested'. Please note there is no guarantee that the
still pending patches will be processed, due to prioritization.

Do not post any other contribution for at least 2m

Paolo
