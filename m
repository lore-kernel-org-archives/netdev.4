Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611614;
	b=nGptW3dAnrNHgApknh8pu6B651o8H7cpG4Q4+G7zO+o9Eq/bSDIvloXbAt1NYJfcNj7F
	 xEk9SA9wnMKm4hWVoQkSeDeF+mwa012h8paIh6GUfIzu/aQGnH/cKlawOZr/9dE7ePxrK
	 xV+WTh29/7xZm9rrbKsYlHEQCKVxoYvE87KgXdeQ7WpMo+c2tKI9VR3OWaBEQdYNOMRny
	 fhnv7TLX8BiwLe5v2zYRikEh5InVxdzOjgiRsUzsB7KOKIwloepbr5/+SDurR8kEM+3ey
	 jswaHTqR8l9HredhoxkEr1fAvasdUwmrmTuRJjqpzt9lk47eXCtwmV9iVskGenkVk6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611614;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DNbDcqSCcqMEf8Wwe7iEK5lV7TNC7QsnHEiaZ0ztYpI=;
	b=qe4Q+YW3B7b/wK21mHMRVJ/90k/be2UKc/bf8Qq+5XRuJ0WqnbkaaKLTYSBWOYQnOrez
	 3hy2/6dk5sSc6u7A4KCFMsJ7PfWkB3C8SslM156Up1XqXbQ7FMOXiRj7K7xJXiTL3Iusl
	 uHiXnLyhM3oaTJDXnnQE8X+YaxPLh/PvXP6Bk8nQhi2okipUcwt8X49rECk8duf2ccCZ9
	 3/HSJDw3zD4UE72/vAr+O7ATmHFrbbQXW8598vNdAN6BfmOkQixBEozA6TsaUPHw36vTV
	 Tn/OU+tBce0AnaVjqPjD5tkcLaryya6OVZSLVynhXVsLBcLmtaCrHpOT3k8ZSt3rUEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tjishkes;
	arc=none smtp.remote-ip=91.218.175.211
Received: from mta0.migadu.com (out-211.mta0.migadu.com [91.218.175.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3836C606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3836C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tjishkes
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3OvdFHMEEtAVGX9WSYXBfu3KtjKZmRKuzk6aTXn0/4U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796611611; v=1; x=1797216411;
 b=tjishkesAwtnyWxSKsqES6VdYnaUvPMMTOKOnszVAcyD1p4sevk4AMnr2jNmk0aR2i/DoN3r
 EZpPdMQrYdIKp1tsg0maulXOStB7ZGbj3AAZJWeh9l7xY8Dkc8+wdZy/AA3bsATwTPEnmDBcmQV
 QK0nfF17BpDElqB9WME/6qUs=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a31fb23cc890fde6;
	Mon, 07 Dec 2026 02:46:51 +0000
X-Mizu-Trace-ID: a31fb23cc890fde6
X-Migadu-Flow: FLOW_OUT
Message-ID: <ad6cb451-0276-467e-8d87-f35e52f85bff@linux.dev>
Date: Mon, 7 Dec 2026 10:46:49 +0800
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
Subject: Re: [PATCH net-next] netdevsim: add debugfs knobs to fail net-shaper
 ops
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 zhaochenguang@kylinos.cn
References: <20261201022735.3588142-1-chenguang.zhao@linux.dev>
 <179631887253.3146.4402323430500483472@kernel.org>
Content-Language: en-US
From: Chenguang Zhao <chenguang.zhao@linux.dev>
In-Reply-To: <179631887253.3146.4402323430500483472@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


在 2026/12/4 01:27, netdev-bot+sashiko@kernel.org 写道:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The patch adds three netdevsim debugfs knobs for fault
>   injection: fail_shaper_set, fail_shaper_del and fail_shaper_group.
> - [Low] The commit message says the net-shaper core "never rolls back a
>   driver failure against netdevsim" and adds all three knobs as the fix.
>
> --
>
> netdevsim: add debugfs knobs to fail net-shaper ops
>
> This commit adds three per-PF debugfs bools to netdevsim:
> fail_shaper_set, fail_shaper_del and fail_shaper_group. Each one makes
> the matching net-shaper driver callback return -EINVAL with an extack
> message. The goal is to let the net-shaper core's failure handling be
> tested against netdevsim.
>
>> nsim_shaper_set(), nsim_shaper_del() and nsim_shaper_group() always
>> return success, so the net-shaper core never rolls back a driver
>> failure against netdevsim. Add per-PF debugfs bools that make those
>> callbacks return -EINVAL.
> [Severity: Low]
> Is this rollback rationale accurate for the del knob?
>
> The core only calls net_shaper_rollback() after a failed ops->set in
> net_shaper_nl_set_doit(), and in the rollback label after a failed
> ops->group. A failed ops->delete just returns the error:
>
> net/shaper/shaper.c:__net_shaper_delete() {
>     ...
> 	ret = ops->delete(binding, &handle, extack);
> 	if (ret < 0)
> 		return ret;
>     ...
> }
>
> So fail_shaper_del never reaches any rollback logic. It only checks that
> the error gets back to userspace, plus whatever partial state the core
> leaves behind. For a NODE delete, for example, net_shaper_pre_del_node()
> has already run before __net_shaper_delete() fails.
>
> Could the commit message describe what each knob actually covers?
>
>> diff --git a/drivers/net/netdevsim/netdev.c b/drivers/net/netdevsim/netdev.c
>> index 0372a9bd63bbb..fce044a455be7 100644
>> --- a/drivers/net/netdevsim/netdev.c
>> +++ b/drivers/net/netdevsim/netdev.c
> [ ... ]
>
>> @@ -1193,6 +1229,15 @@ struct netdevsim *nsim_create(struct nsim_dev *nsim_dev,
>>  					 &nsim_qreset_fops);
>>  	ns->vlan_dfs = debugfs_create_file("vlan", 0400, nsim_dev_port->ddir,
>>  					   ns, &nsim_vlan_fops);
>> +	if (nsim_dev_port_is_pf(nsim_dev_port)) {
>> +		debugfs_create_bool("fail_shaper_set", 0600, nsim_dev_port->ddir,
>> +				    &ns->fail_shaper_set);
>> +		debugfs_create_bool("fail_shaper_del", 0600, nsim_dev_port->ddir,
>> +				    &ns->fail_shaper_del);
>> +		debugfs_create_bool("fail_shaper_group", 0600,
>> +				    nsim_dev_port->ddir,
>> +				    &ns->fail_shaper_group);
>> +	}
> [Severity: Medium]
> Should this come with a selftest that uses the new knobs?
>
> Documentation/process/maintainer-netdev.rst says:
>
>   netdevsim is reserved for use by upstream tests only, so any
>   new netdevsim features must be accompanied by selftests under
>   tools/testing/selftests/.
>
> At this commit, a grep for fail_shaper only matches
> drivers/net/netdevsim/netdev.c and netdevsim.h. Nothing under
> tools/testing/selftests/ uses it.
>
> The text below the --- line says the goal is to test the net-shaper
> rollback, but no upstream test runs these paths:
>
> net/shaper/shaper.c:net_shaper_nl_set_doit() {
>     ...
> 	ret = ops->set(binding, &shaper, info->extack);
> 	if (ret) {
> 		net_shaper_rollback(binding);
> 		return ret;
> 	}
>     ...
> }
>
> The rollback label after a failed ops->group is in the same state.
>
> tools/testing/selftests/drivers/net/shaper.py already runs against
> netdevsim through NetDrvEnv. Could the set and group failure cases be
> added there, checking that the hierarchy is unchanged after a failed
> request?
>
>>  	return ns;
>>  
>>  err_free_netdev:
> [ ... ]
>

pw-bot: cr

