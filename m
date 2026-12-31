Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714657;
	b=LL/iykYqrgWCcubkOiwcCIZv6s38N4WG8ihHGRapIdz6XbAOpO1mFdEGuhXz0uv8NRsB
	 YsMcvI6PyprRwX3scsyfvr5eE5Q1Tp/7QQsGWjJqoyMNRZEA5w7HGjx4fSeYo49QLforG
	 eyUyz4+HdN5UEy31atxXG14KhEIev+7N3kgrYxMXfmfMQAn07jTMQCHd6lVFoqm03NquL
	 8zXWricgt8zmVWv2VKC5esnvI9vu68GztV6c0gywP631cSixFtoX40riznsqfUEKQ6Ybg
	 W36j2bhwtCt1CAADt1PqNriHzR/P8K8WiFqmvyPGkO69g5521Ym+5RWVoCc3uYQM60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O1aEO4EfDiQXRYXcXGDszGUOOjenCnE+4X9ycoyCFOE=;
	b=WObm36Q5z89ZmnW/QW7BdKnCRl+8T6Esxj51lK39MFlULhN+4156XzLsxRNTxHhpBEGl
	 0RoEvIlxsslZfZBlbZMazI0IySGC1LkJ6+9m+SLp6PL7RlzO67X0cxb71qjIUl+vEBotY
	 aF2M3dRfGGwFz0QahOLDe4qar1yziai4KFd+5uTW9tl0Fke2v5VOaUQoPLao2bzaFWWl0
	 KxK7Rng1FKKObR4oUdWlTVh1i/zQoQp5L43W/AEirQDUq+40U7NMGJ7oMLGcC0n7qoJSo
	 axe4EBc7v75ZinVrOlZk0vQVKmYZN6R2cPfnWUQJptHHlftcpmfXLq2NaORXFwf9Szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRM9L8BQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C8B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRM9L8BQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33fb4680717so16202690eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 02:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714656; x=1799319456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1aEO4EfDiQXRYXcXGDszGUOOjenCnE+4X9ycoyCFOE=;
        b=HRM9L8BQLeK3skjJrkzW4iQ6Rahmzemk5KUKuuPzuCsaEw5pULs1I4mnzaEdvnLLNT
         h/15NYwFtp7BOJi5jyv+ZMZAQ8FcDw7FB1YjwmGQVjTmBgtFCW0uoE6puyleMU9hFtmi
         NNbScZqaEyXFp5JLF8r+MBLWdRkg3s3YN/n0N2f+O3mc0v1uGKtK+ZcWVNoIPuSU9qsS
         0jGXkf3DKrhWWX8kysFbsfeq7krP+DQlzEryzHXfHkqt+Mak4oiTTC/QekzRcxCWiHg0
         my00Vambkqk453HeuiPBQHa2e/m4r1roeZlnuR59N9VIpzYNxoNp6W0r7M4gENzeFwZH
         dtWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714656; x=1799319456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1aEO4EfDiQXRYXcXGDszGUOOjenCnE+4X9ycoyCFOE=;
        b=CHSLKl1OB3XUMGvWSjiMjTJGnyxUJ8nyeoZ9UKzm+re8NrHTDHVtTZtjYDtG9e+iJm
         47bTCwXJW1e3lxhCFNPDGbGU8ggzogmMO3+zOB1bNXsGPGCFZIuxAmTrVqQBouDDXu3a
         ZVqemzkfvv2P+in/X3HNBiRMTJCfEuq4LSPn20Ybu7HPXsspxrPSzJsJXH/duD5JUgpl
         GSiUiLhNwwXCPObIIqaiYZ/CmiE3VDhAaEqjqpZJOe58E+q2or6aJH64ZZ36jO/2Qjo7
         BWW6k9kXbhMewoCAZFx5YiYs1Z10G7K/BzomDZtR4vnObjUaXFWkGHTXWiAxvka+1yLc
         J1fw==
X-Gm-Message-State: AB4q+uEJylNpK78BkDX6k9V5o/kPKMzRyXhx4g5pE2h9vJ19TlkfPMbL
	8vCpEXnOPaEPyMHG3KrdU573dPUUtPb7h1rYBnvph0WZsiCPGgi+YW/d
X-Gm-Gg: AZFdTZf/KDVXLr1fqV3B7NW+UT5RWF2fa0FulIjkwet0+Lw2CsKhRKpZ/D4jfkKjW+H
	04mWifaqMCiQZLaLqbGMUvgmORcjdcYACaSlvyOyKN67lZpDUcPcwsKeNqqehYAZzczKGPsrYdL
	wET4RLqR0cgPquHwr7PZnjv6mY4nfpHJu/GWiuTg1m/PuppSEUjGV+cP+1r/taG1Oxz/vbuxXMy
	T4OuyllPVyYlrghp/v6N+F41YIb06IAszxs2/3i4f+TfnISjVDfGTV0RM3BRjNbcYqha7xsPROu
	pb0sKdekyoSMduHwNFzT3DIbzXeD0K8JakGXcWmYX6MR8YLhETe0ZwfKKiFyIp8VscNNtGOeZ6U
	ymbaGcBfk/CwCL19vhwQGJ/Kaxrc7xbYrIpn7Mn8tuTUEXNPCnRy4uy7dpNbwp1YH01tPe4B277
	Is+YNF9XNAMFmHm4eKS+U5WHOwvd5ixXZ7jj+A+DgKDbEu8rWy9leqByvnKnl3utUCjFXkIT5II
	3P2+C+fAn63yNqBryeDgREgyzmUjxpM70xGiU3hAcY8fJhP2XzCSh11esS0VT9RScVelADQf0pu
	x6u/MINvMh4PTiAX7DyahcekSRLPK8dsZwlcY4WX+Vc4fkP0OqMMWwCqi1YdYzjeGgPabAT6xBK
	52UQHeShhQg==
X-Received: by 2002:a05:7300:f691:b0:36a:1709:458 with SMTP id 5a478bee46e88-38b27aa842cmr43694236eec.27.1798714656386;
        Thu, 31 Dec 2026 02:57:36 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm48864393eec.19.2026.12.31.02.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:36 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Tao Zou <zoutao@linux.alibaba.com>
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	ycheng@google.com,
	nanditad@google.com,
	vanj@google.com,
	soheil@google.com,
	jiayuan.chen@linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp_bbr: fix a connection stuck in PROBE_RTT after long idle
Date: Thu, 31 Dec 2026 10:47:53 +0000
Message-ID: <20261231104753.337979-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228134353.v2.2-zoutao@linux.alibaba.com>
References: <20261228134353.v2.1-zoutao@linux.alibaba.com> <20261228134353.v2.2-zoutao@linux.alibaba.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 01:44:14PM +0800, Tao Zou wrote:
> BBR leaves PROBE_RTT only once tcp_jiffies32 is past
> bbr->probe_rtt_done_stamp. The connection can stay idle for an
> arbitrary time after the stamp is recorded

Reproduced and fixed. Tested on arm64 QEMU with KASAN (HZ=250), on net
at 32e1a4804, unpatched and with patch 1 only: a BBR bulk transfer over
veth, netem 20ms delay and 20mbit rate.

To get a stale stamp without waiting for weeks, I added a test-only
module parameter that subtracts an offset from probe_rtt_done_stamp
right after it is recorded. So this simulates the elapsed time; it is
not a real idle period, and the idle restart path was not exercised.

Offsets 0x80000100, 0x90000000, 0xc0000000 and 0xffff0000:

  before: still at cwnd 4 in PROBE_RTT when sampling ended, more than
          12s later, for all four
  after:  left PROBE_RTT 27-32ms after the stamp was aged, for all
          four, and cwnd recovered

With offset 0x90000000, bytes_acked grew by 2.8 MB over the sampling
window before the patch and 16.2 MB after it.

Without an offset, PROBE_RTT still lasted 235ms before and 220ms after
(one sample each). No KASAN reports or warnings.

A valid probe_rtt_done_stamp is at most msecs_to_jiffies(200) ahead of
tcp_jiffies32, so the new before() check looks right to me.

Not covered: a real long idle period, the idle restart path, packet
loss, IPv6 and real hardware.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
