Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533339;
	b=nGrcrUl5vDkR5vErVsgbQpd2bfHjbh+puS/K8qEvrISMwyI1GDPwjeFLtV2CAyi5N4zp
	 aGPVGaojdqdAcDx5ptHKD9btEvI0P7DUnwm9WGqF9eiX6FNMSfwErA+gD4la4gxoi6p0o
	 GprWT4WfYs/jdtnsiSIv54tD0Mr4IkLC+JXYKAjl8lc4HwaFJPpFnFI7Yg83WblZwwLFg
	 UhHUBrpDy+xTkVqx5WLLV2jqBknyL7RkHzdGumzhx3li/2N31ZGRNUCUXbLNNuZUyJTC6
	 2FvHWKY3WdnGKZFiiKfoA/qvwTSHwOGwjkh9dZ9q3kiAOHzQ9MaBa7dWTu9Z266GHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
	b=duJ1LP2z4wIyo0el8UGlQKUxdIWBaoB96BffTuS7twqaZWqxutv/h5HvaqdtmyJC6gTN
	 Sp2xOmO8as6QBHgEZs4gRahp595BTH/oGZGkMTgHbh2gIPVulCQFG8vDiLCATN+9huUSc
	 1t9ufiNPMy6H9PhuAzWnL6juyQLJ1zCmNqk3UZlCk/K79ST5r2oL/8ae9Va59GxJf9yAl
	 em/QfXwWxMf0xFAz4hdYHAVSHRKXZV2sx+QWPSGgNKeUoMyO28i4mkyUF0h0Yc/rYYX8n
	 3D2OQezALHZ5Ed31UGTiNEnN40iL6zRjU4gV2nOF2Kew89QRP4sOLwZsdJ1aRrGkMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7T0opYi;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F535606A686
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F535606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7T0opYi
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so1402689eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533338; x=1798138138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
        b=A7T0opYiLO9FbnEE0AocussR/tdTytFu59g3LSBH4KpO2F+gfIAKsCOAg9e45ma1dm
         624BclLH3QC/kp28QHxX8CiAYL6Tu+YsEjqF04eU0DjvxQ4pMksIhFBqknhWMI+8aX6o
         b0sBR1XnOi0E9ct1v3h+fG0PDhDc7qAp05GbFy4W1uGYHtlDAtNAwmrmXsq7mMxunZch
         gFEaqBnMhfg9vRXbBj9czu2NmzAXkPoqS1nNVtuEZo4duJzKQw/L4mr8QO6BigzWuXKp
         LBmcRmreaTZ+avuIY15nXecQYD/ibGJY6qBwHcNbOyec7jeshJqxsX7R0yNmTjyE7K1M
         Dmuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533338; x=1798138138;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ArK2SP62NE6vx8HpPqSgdpd9i7I37M5HVmNSyXR4caY=;
        b=0j9fcmXsf/PXHBAH/kscmr24XQIPS5TwN/i7YmYTYwgycvyJJzDyJ6iAIGTE0dWZX4
         EPfXpAr+7CuydKjF8OhYC5stf4E2vrd1u9yiHiRoSpAPCoM8AoKE3hzCE1Enp6fsxz9h
         K3ZSzUyxAGUgwRIospqHsCooafmipbLYqovjYkZmEZ/jZRDrW3ZhT105Es82oiY7ONe1
         VH32FzwgPr3oJhEaVBLEpo9dU8PoA053SW00i43cLTsI/hJDU/SckF01iD2BL7Lk5u/N
         UBUQJFeLbQnH9z4ArPDQ6WCCVFL4ebjinqNuPDpfcudOGlHzWbSOXb7LnO1TqVpjpdr6
         1LEA==
X-Gm-Message-State: AB4q+uHWfkC0g/r/709OOyWOHSKpjEKhEITx9IGm2diqPk6SbEPrVGPq
	caBGNOObwCdAqRlPHrgNp0CT23SO/bprEdC47V+9KwvlpcXIntEzqiui
X-Gm-Gg: AZFdTZcTn0NDEHrKIByO97fx6Vj+CqyWxOziWI/doL0PlGqqENvWXfTqCZjZAP3TIRO
	nxhQr+zqgFymVHNbMaBEPFUhz+jOog030DxGJZje0LYRqsBErgKHKXaBNmAl5z2MLAtKOlspZD9
	GQn+pp8joGUKoaKNo377OuhrYdJkH5rc9seMCGGas5hdAQ7iI/jTvWTAWwTiiGmNsMSZSe5rOES
	0UUJ1qVC6+b49pKzBLD/Gae3xh1lVOsJUvzHQcSHNe/YWtD9OIBPT/ZByVrs85aujAXf8NSbv++
	0OQeEGQscWevvpGxdKGbSNTZZCB/6DEw7a6dO7m5hjya6ZaguniqGsnYu3i4jrx3VfssQJpSCdm
	2mYjOc3CNktf6ZCOw9oVfYjWA3oA+CFRf7kmHxKB06LVBz3IDSHqgcedY6jrFiXlHYA+n4JC6KH
	YJWrJ0aElufvLlGVjDxO8QAjGStWIo8DCt8I0TVsT+YvZ6YYycCKT0mXesVoxgkJWF0qcHHfmKh
	krLIk6Bqu+rsw2nCAx707gvOO0uViJTx14f8uX5VMlddLF3+Ogd/2B0O9jYy162jRAvt7MG3Gde
	xwtiCN5hFPgF2ZBahLq4baIswZtvoM3nAFtw7py7xeBniZrkhkaF7riiyFR52NTnSvaoE5OCSTR
	a1NM0fpAG2PW95Dqn+tl0FW3Orzb6wUyCJUoYPZ9FWuc=
X-Received: by 2002:a05:693c:2d94:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38a725857d9mr2831582eec.7.1797533338118;
        Thu, 17 Dec 2026 10:48:58 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm11725509eec.16.2026.12.17.10.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:48:57 -0800 (PST)
Message-ID: <a7d745bc-56eb-45ae-ac85-b973b8b6902a@gmail.com>
Date: Thu, 17 Dec 2026 10:48:56 -0800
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
Subject: Re: [PATCH net-next v3 02/11] selftests: drv-net: Add tc-flower
 police offload test
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-3-mohsin.bashr@gmail.com>
 <179751860610.3147.11892701455219500924@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860610.3147.11892701455219500924@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 6:43 AM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] In tools/testing/selftests/drivers/net/hw/tc_flower_police.py,
>    _add_filter() (lines 51-54) raises KsftXfailEx("Rule not offloaded")…
> 
> --
> 
> selftests: drv-net: Add tc-flower police offload test
> 
> This adds tc_flower_police.py, a selftest for tc flower police offload.
> The first test, offload_flags, checks that a skip_sw rule is reported
> in_hw and that a skip_hw rule is not. Tests report XFAIL when the device
> does not offload the rule or hw-tc-offload cannot be enabled.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> new file mode 100755
>> index 0000000000000..fb4fe2ec6901b
>> --- /dev/null
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> +def _try_filter(cfg, rule, action, pref):
>> +    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref {pref} handle 1 "
>> +              f"{rule} skip_sw {action}", fail=False)
>> +    if res.ret == 0:
>> +        defer(cmd, f"tc filter del dev {cfg.ifname} ingress pref {pref}",
>> +              fail=False)
>> +    return res.ret == 0, res.stderr.strip()
>> +
>> +
>> +def _add_filter(cfg, rule, action, pref):
>> +    added, err = _try_filter(cfg, rule, action, pref)
>> +    if not added:
>> +        raise KsftXfailEx(f"Rule not offloaded: {err}")
> 
> [Severity: Low]
> Can this report XFAIL for failures that have nothing to do with device
> offload capability?
> 
> _add_filter() raises KsftXfailEx whenever the skip_sw "tc filter add"
> exits non-zero, and it never looks at the error. The commit message says
> XFAIL means "the device does not offload the rule". The same path is also
> taken when:
> 
>    - act_police or cls_flower is not built or cannot be loaded
>    - the tc binary cannot parse the police syntax
>    - a driver that used to offload this rule now returns an error
> 
> The last case hides a driver regression. A FAIL would be the expected
> result there.
> 
> offload_flags() adds the software-only sanity rule after the skip_sw rule:
> 

The test's config lists CONFIG_NET_CLS_FLOWER and CONFIG_NET_ACT_POLICE, 
so on a correctly configured system I expect a refusal to come from the 
device.

Regarding XFAIL hiding regressions, I'd expect the CI to catch such 
regressions per device. The reason is same would hold if we used SKIP, 
which would also hide regressions. If we used FAIL instead, devices that 
do not support the feature would always FAIL rather than XFAIL.

>> +    _add_filter(cfg, hw_rule, _police(100), pref=10)
>> +    _check_in_hw(cfg, 10)
>> +    # A software-only rule only needs flower and act_police
>> +    tc(f"filter add dev {cfg.ifname} ingress pref 11 {sw_rule} skip_hw "
>> +       f"{_police(100)}")
> 
> So a kernel config or tc userspace problem stops at the XFAIL in
> _add_filter() and never reaches the skip_hw rule. It never gets reported
> as SKIP or FAIL.
> 
> This is still present at the end of the series. offload_flags() does not
> change, and police_rate, police_isolation, police_dst_prefix,
> police_independent, police_delete, police_channels, police_ring_size,
> police_rss_ctx and police_link_flap all reuse _add_filter().
> 
> The later commit "selftests: drv-net: tc_flower_police: Test police
> parameters" already handles this in police_params(). It adds a skip_hw
> rule first and skips if that fails.
> 
> Could offload_flags() and the other users of _add_filter() do the same?
> Adding the skip_hw rule before the skip_sw one would work. So would a
> software check that the action can be created, done before a skip_sw
> failure is treated as XFAIL.
> 
> [ ... ]
> 

