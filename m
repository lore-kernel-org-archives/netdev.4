Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828971;
	b=Lw1AJQdkh6aZb02SP8q9nmkWLPHmhjVqCzj11xQfvsTpUp2xWu8ZQl9pQtv1afQngLvL
	 U/dauX3zttd2NXH9p4aNmXQps2OfiFh+KL+wBtoDWLzWHi9htKF5sgV70DLPrdRwpGGqJ
	 +iDxPLDJTlboWovFxzTkZZp3IUO4YIz6psEjvJpP7rYCPIf3E+olGDwvkwzzoL1q3wPf7
	 KovWxZxuhmhMZhnwTZvJrK1swDGvXpb4FVhExaXAv1ZCrQ/KyoN/U6WHqrmkLv4Ox/rfl
	 Doprjp04JgpCTDoNgxXVZzKfBqxC1ZCE1C88PfIPSJta2FOceFs86nnrMvpyY8908kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TjKR1WAubhhRbrnM+uCIEcvv4rBFtivF4LkXEIn5WyM=;
	b=JRW661XxX5eICco9Q97dyaYUMvZwQ1BE2qkYK+YzeJrk5mR1p6+4ktxAVPfXrbg9h6Q2
	 LynSPf2oY8eFTSHV7Ajlt4lbzoOx4VFcGiLVRWJ3KD01i7FWm7xDhjw2JM74lKgnW+woO
	 euQq5czmhff6aJuuiScpR59RJFaJMvku0wJKAha9KC3d1jiMQ90Ke7zvXRi3oeBRSIadO
	 E/Yw8ELU8Fp9IDGqLrjADLS6FMsodJMIJhqGzAH/KrApJp5TWrYc8Bms0rSq/aTYjTN8G
	 69R6uXzc/0yuT4D5Ac16g94TZfeMjtGJpDXEGIBkpgh55hYwI8b+qB+JyaED/lsg33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XtIRI4D;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D783C606A33C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 15:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D783C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XtIRI4D
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd69954c755so676449a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 07:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796828970; x=1797433770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TjKR1WAubhhRbrnM+uCIEcvv4rBFtivF4LkXEIn5WyM=;
        b=0XtIRI4DtR3hIzU1jqG1vB2deCVK768YqcWNDsPN1GJlXsgVJZczXbFjqqNmJsQ1mb
         fTjIJYnW+TEwRDuiPf4RkaPa2JUebqb10uYM4rkVBQEBTCvFnkc+oka6BgoUR8cTGFJa
         /oGilnHdlC8wu7DWcdNhwq0IyRlpSaV0dLcHQb1Uwx2X5LUig3UnY84qDJXjL5s9L069
         IfpMu3QQlW/oBulSqHUxiCFnMJcgaAL0oQYTLl5klCfL4FjhUcioHtjzne2iYYXttKdT
         QiYfP0sN9XUxSjlAnqjfozSqXV0jrsCYELjmSKX3miVvCFnhp2DTaXUDC8dbnpE32Dvs
         2Pnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828970; x=1797433770;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjKR1WAubhhRbrnM+uCIEcvv4rBFtivF4LkXEIn5WyM=;
        b=mIKOswdBdd7ocSASxMMX+9mNFXHqsfDdHR2Ftm30HBb7ASijIfjchq7cjoc9dDDShL
         2Igec/yOGKERXGrzutwnZRipi80qjM3CzGXDg4rrVqH87PsZdjq7ieGQldzrDnHyn9d7
         /EL0TUawDis7g6zhxFXXQ8kXZe2V8YKjOauFH0Wu0yqO2v2HvipPbLVSn1e8vb5Iy11S
         HKTVg4cp01kWI7fKh9r7ekpm+DRq8h/dOmXJfvQJnfRhKl0UO6elksI9seS4AgRIa5+0
         Cv601UDt/WtEeDvnTR9gThAqD2CY1FFMN7s1hmOy9CVltU9epxyxr66jIWxyxv9TkmBB
         zlRw==
X-Gm-Message-State: APuU4Z8+NFEDUj/xASNmCaMg4X7cq1K8Kne3flfvuDyUBPbT45tzKIj7
	Fo8PSeKf6zx8NTzMQ9WPQQo+NmztIvappdYGuJIOKHpuiD8Gi4/MLIo7
X-Gm-Gg: AZFdTZdWYHk95U7x32+Il9yR9YRftMnOItXcNK8ww6TSvwYTYBuvjp6FK0iIGsh9B8U
	TN6oJtiPWuLlDHGnHQhQUyRWYPv3xc7Krb16ypmNcNBVd0M+FTiXzBK98xtOxA467mEMnrh38YD
	WHn/Fnd/IllZhz5jrTaL+cxbEUjxXRo60wLvm1X3IDBurG6Vlpw1hhW3mB+8m/wRVDS0y/QwWHc
	omvHyHEM3O1m6fVc5ldmUwAg7TlWTr1PaBQiOC0Gl8ChMDheNPGupu5IvJNWwUp/Cvft7jsWQbD
	26w/BqAG5b5GarsyWjSpmSsDAITrYl3Rqo0k6t8lh1mKpj7ONl0Go/aJTXEZXfx/fM25JJbKK96
	JMPvgSKlzRIv093dzGZoOsMbbf65Nfnam1lKLT0PP8lGJXgTNQZlHGkbbSYn0nY6MRG2u6e45bM
	b9VE6BclnIlrXMEM/3F9wlALl8HTM+PVq2c9tqVccfGRHpUKEQ7sJSbr4PtUg9+W81h1ZglIIAx
	9mrwMjLOgnV+Ap4haJ+hinb7ig/2sagCyRjwRWlCPAoBvSpSBI7v01JvtXW2GZSInuQswPM67Aa
	t9LDwms3AN5TP6f9f0tBSXyUnXmCi050HB2cXA4PDJPrEwGwkB4LrNmravVN1GCB3w==
X-Received: by 2002:a05:6a21:7a4c:b0:41b:17ac:bdf3 with SMTP id adf61e73a8af0-41c5aff5ecbmr3298003637.30.1796828970017;
        Wed, 09 Dec 2026 07:09:30 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::1205? ([2620:10d:c090:400::5:c753])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174734da3sm1655765a12.19.2026.12.09.07.09.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:09:29 -0800 (PST)
Message-ID: <7c8aba64-6782-4c20-9221-30207102251b@gmail.com>
Date: Wed, 9 Dec 2026 07:09:27 -0800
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
Subject: Re: [PATCH net-next v2 03/11] selftests: drv-net: tc_flower_police:
 Test that rules do not leak
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207053305.1619757-4-mohsin.bashr@gmail.com>
 <179676208488.3148.9980920961744635436@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179676208488.3148.9980920961744635436@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/8/26 12:34 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] _scale_fill() runs `tc [-force] -batch <file>` through cmd()
>    without a timeout argument.
> - [Medium] selftests: drv-net: police_no_leak() refill with force=True
>    masks leaks
> - [Low] The commit message says the test targets two driver bugs: a
>    missing release on rule removal, and a missing release on a failed…
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test that rules do not leak
> 
> This adds a police_no_leak test to tc_flower_police.py. The test fills the
> device with skip_sw flower rules that carry a police action until the
> device refuses one. It then flushes the rules and checks that the device
> accepts the same number again.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index a87db0324b710..1a283e8d00870 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> +def _scale_fill(cfg, count, force=False):
>> +    with tempfile.NamedTemporaryFile("w") as tmp:
>> +        for i in range(count):
>> +            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
>> +                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
>> +                      f"{_police(100)}\n")
>> +        tmp.flush()
>> +        res = cmd(f"tc {'-force ' if force else ''}-batch {tmp.name}",
>> +                  fail=False)
> 
> [Severity: Medium]
> 
> Can this tc -batch run take longer than the default cmd() timeout?
> 

Already responded to this on v1.

> No timeout is passed here, so cmd() uses the default from
> tools/testing/selftests/net/lib/py/utils.py:
> 
>      background=False, host=None, timeout=20, ksft_ready=None,
> 
> The batch has up to 1025 skip_sw flower filters with a police action, and
> each one needs a synchronous driver offload. A device that takes more than
> about 19.5 ms per offload would run past 20 seconds.
> 
> When that happens, cmd._process_terminate() does:
> 
>      stdout, stderr = self.proc.communicate(timeout=timeout)
> 
> This raises subprocess.TimeoutExpired, but it does not kill the tc child.
> The test then fails with a traceback, and tc -batch keeps adding rules in
> the background while the deferred tc filter del and clsact qdisc cleanup
> run.
> 
> Later in the series, police_no_leak is followed by other tests such as
> link_baseline and police_rate. Could a leftover tc -force -batch add
> filters into the clsact qdisc that the next test sets up?
> 
> The bulk flush and the deferred cleanup in police_no_leak() also use the
> default timeout, and they remove up to 1024 offloaded filters:
> 
>      cmd(f"tc filter del dev {cfg.ifname} ingress")
>      defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
> 
> Would a timeout scaled to the rule count work here? Other drv-net tests
> already pass a larger timeout for long-running commands. This code is
> still the same at the end of the series.
> 
>> +    if res.ret and "Command failed" not in res.stderr:
>> +        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
>> +    return _count_filters(cfg)
> 
> [ ... ]
> 
>> +def police_no_leak(cfg):
>> +    """
>> +    Fill the device with police rules, flush them, and check that it then
>> +    takes exactly as many rules again.
>> +    """
>> +    _setup_clsact(cfg)
>> +
>> +    limit = 1025
>> +    # Each rule uses its own address, starting with the second one
>> +    if _local_prefix(cfg).num_addresses <= limit:
>> +        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
>> +                         "addresses")
>> +    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
>> +    if not _wait_police_freed():
>> +        raise KsftSkipEx("Police actions present before the test")
>> +    full = _scale_fill(cfg, limit)
> 
> [Severity: Low]
> 
> Does this test cover the failed install case that the commit message
> describes?
> 
> The commit message says:
> 
>    Drivers often reserve a policer or a classifier entry before they know
>    whether a rule can be installed. Missing the release on rule removal or on
>    a failed install leaks the entry, and the device eventually rejects valid
>    rules.
> 
> This first fill runs without -force, so tc -batch stops at the first error.
> The only failed install is therefore rule full+1, and it fails because the
> limiting resource has run out. That means the driver cannot have reserved
> and then leaked a unit of the limiting resource.
> 
> Suppose the driver reserved a unit of some other resource and did not
> release it when the install failed on the bottleneck. That resource held
> at least full+1 units at that point. After the flush it still has at least
> full units free, so the refill takes full rules again and this check
> passes:
> 
>      ksft_eq(refill, full, "Rules taken after the flush")
> 
> The refill's own failure at rule full+1 happens after the last measurement,
> so it is never observed either.
> 
> The caveat "it only catches a leak in the bottleneck resource" does not
> say that failed install leaks are never exercised. Could the commit message
> say this, or could the test take a measurement after a failed install?
> 
> This code is still the same at the end of the series.
> 
>> +    if not full:
>> +        raise KsftSkipEx("Rule not offloaded")
>> +    if full == limit:
>> +        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
>> +    ksft_pr(f"Device full after {full} rules")
>> +
>> +    cmd(f"tc filter del dev {cfg.ifname} ingress")
>> +    left = _count_filters(cfg)
>> +    if left:
>> +        raise KsftFailEx(f"{left} rules left after the flush")
>> +    if not _wait_police_freed():
>> +        raise KsftFailEx("Police actions still present after 5 s")
>> +    refill = _scale_fill(cfg, full + 1, force=True)
>> +    ksft_eq(refill, full, "Rules taken after the flush")
> 
> [Severity: Medium]
> Does -force on the refill hide some of the leaks this test is meant to
> catch?
> 

Possibly. Will addressed this in v3

> The refill batch holds full + 1 rules, so -force only changes the
> outcome when one of the first full rules fails. If rules 0 .. full - 1
> all go in, tc -batch reaches the last rule in either mode, and refill
> comes out as full or full + 1 whether or not the flag is set.
> 
> When an earlier rule fails, -force lets tc carry on. The extra rule at
> index full can then take the bottleneck slot that the failed rule left
> free.
> 
> Take a driver that uses the action index as the policer slot, where
> classifier entries are the bottleneck. Assume the flush leaked the
> policer behind action index 1:
> 
> - On the refill, rule 0 is rejected, and fl_change() drops the new
>    filter through __fl_put().
> - __fl_put() only releases the police action later, from
>    fl_destroy_filter_work().
> - The remaining rules therefore get action indices 2 .. full + 1, so
>    rules 1 .. full install full filters.
> - _count_filters() returns full and the ksft_eq() check passes.
> 
> The same happens if the driver leaks the match entry for rule 0's
> destination address while policers are the bottleneck. Rule 0 fails on
> the stale key, and the extra rule fills the gap with an address the
> first fill never used.
> 
> Without -force the batch stops at the first error. refill then comes
> out below full and the leak is reported. A device that still accepts
> rule full + 1 is caught either way.
> 
> Is -force needed here, for example to ride over transient failures on
> some device? If not, could the refill run without it? Or could the test
> check that the accepted rules are exactly handles 1 .. full?
> 
> This code is still the same at the end of the series.
> 
> [ ... ]
> 

