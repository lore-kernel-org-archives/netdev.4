Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363872;
	b=DTWlInIZFLZQEiM8JfHjgpOvDfhXapZg2Q14MZooGPGvLyBYjyQUIyX2i2sbR6tsWbJe
	 aFzfOpTsRRODJhLAxbQZ7wZ3I5BU1x/DyOql+X6PKDNlA/2BCRvFOHeB9f5QAgfll8cJh
	 AfV1ghiDJeU67cAGs2Ia7/jyAyh0XcKRqrj8lo94gesS4RKNAv8tPHAcOa6yYNvijgVhS
	 Gbc0Wb9bVwW+Xd/Q3CJt2kBpV9O3aukdYHKVqfsSUXD3bX3EqdKE9p+MfFp87QSnXlqfQ
	 ZFag7256qYUoWoU1SRe8yqEJHKq8Kp2x4nvjdcxmcbI387jTuvhYhZRax1kk7Sze7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
	b=KYT5sR1m2MQlaz8YmhargpyvCN4CWD9d1ElWjgGJ3HDzyT4N+R3dcJXp1FgZwpl5oVcC
	 CLVp8ua7yDAH1bqYyzyQSs0k0bol6qHemxcIO03kKLzcMATGcZnZAw3FnRL6bTnLGyquc
	 SXRN6VWN+NUwxu0ntlumZQvww5Y/WLmxROmyj0v6i6waIw82CKTYHmKm5NaUYvtTxr+4U
	 rZXyFIU7tb3YfwwNob/wDyeSB1vW8zTzgZ7W/HQNVR12PwMYQCfvZ+eGsAjHIfSwZovFm
	 TfxEV4pNf8rPPqViWDGpPkzlVXCyLOkulvuGR+ww9QM9osmn89o5xUXzLHo5e18zP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9397E60A2635
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9397E60A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=u9Nv6xw5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10646825e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363871; x=1797968671; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=u9Nv6xw5pv7tPhSNGTLWIziGRMOednOQlDIUz2bQAqfMB8+iixCFzNizH0zwm5Zql7
         lCN/j+PahOR3D5eNy8ELpfoz3g+Catoi5Xgfiw/icOXffODvG0Bs7M2ciL51PSyhoAvi
         RlYzl9twCzV9+IfL3x9As0S6BiMLGabKcV0BM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363871; x=1797968671;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWGjZegnzFq7R1GVgcDrFoUADOnMLYdbhu8SF0aTvL0=;
        b=kHiU3iKYhMKtFWqcAOZrX4+nIfLodK/jTwEsQytYx7msea0Jhn4SjfxPO8KI9Nh6Qm
         riT1dFhOnJlkf4Axw69//p5hfa+w2O4vKZ97ZYGDBMXTLK5eQcm4ISPd55KB4LKWz4qX
         CrI/64sLMqgSn6bcemQlkPvO9mZpwOmwMXbJZN82tx7YNC9scsGmRTGKMi3keR24UJTE
         VQfNcGcI2+t0BO98k+tax5Kg2yGuzPa2y/aUBhEli3btWi4fShw4BQtfcswqHap2O5YM
         SYE0YJXPiMLP/a3oJ8ZVx9T0L10av7qVIgZ2dWoGgiRHM2b67qEQ9HThjCJjmX+SnuN0
         /qXw==
X-Forwarded-Encrypted: i=1; AL+hErHB2F9hpQGfbTgZGdowOOvBpQ6Jo/e3G22KCTsLmZg9GIEpYUb5uRDjby2wvJV5+vTKvlH9F9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQbm377nalfcEHorWXEnDsNDbqXbvmFctvDgBNvrCDBPN6ghl9
	aYDo2RvXkHw4A4nYjD+k/TCmcYGqVoo0mHlhFsJEPBJnCzbLh0IsEhth0o3P3vruO2U=
X-Gm-Gg: AZFdTZdkI4KgAYE/vIPOiVAHfNVVSaEvHXvl/tCJ6BwkHH+LbabfUfLJ92LxB+Z1P3a
	3Eupqo2F7Cq/E3RdcwJ0oQShxFv/oyHAIXf7dfvFu0JF6KfnUz+dcQnGJhdHfmtKLquYQTeaH67
	WHOVWiAH4OYbqnXGnwmwW98z75de8Vux+eDYc+t0K82+e5DeCI9eqKD/IXRg5H1Oi4nx3QwynlJ
	K6A3OrjMkQTrwSxj5+dDx4WJksLI7Ux8T6R7PQ4uLL8fLHWJmo7sZY1hTXpNyHvKRaoCDsjr4+j
	exVRiZttesaPKRmzLcYCZ862qcpFdvc7lb4G7dSe7qoZyxKpbP/O+3Jtar5GkXNxCqJ8raMwKMY
	wWFl2OSTsSu4m1ymMOhyQm3+AT1Id9wPykQ/3/bb679u7TwS442lFyANEMSlaK7BiH9sBNp7715
	ii6Le9NCRFgsM0FrdEWy6h97rrLB73uYz2fKhLmHqqGJz2w+0AkpPA5R3QPEDjEzFWeY+NoPW4L
	Eoqx0o0BPj2woomCF+K35g44UTwtrWWp2AZXBrZ7KXJzqKUYRteOtYq3iGoIGKcNQ0fkeoPOYi8
	sUuotPUJFeI+hUAj1AftzTLpxn+lhpWsA1GojYrW9ARUOHqo/p0qNAqj4W3N6NCHmneJIXg68yY
	YWqO4RQYNDehrEXAvAzOL5jytMhcxRxMgCGZSgUZmTiHMlgG2+FMtOZNf2i/L+l6lJl7i664D+0
	EIdSqugOieNSHIqQs7wqZES6tKRhIx7lQl0uhjSf7FbCiwy9sgWB+3tCxW+p6T7vFhFGRrwGZyl
	Em4suBLwteZRIHypn05gB1NmCxBDoV95nYINN3Qddz/EA==
X-Received: by 2002:a05:600c:c166:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd936b5204mr349475e9.7.1797363871012;
        Tue, 15 Dec 2026 11:44:31 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad3csm587243f8f.6.2026.12.15.11.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:30 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:28 +0000
From: Chris Down <chris@chrisdown.name>
To: Willem de Bruijn <willemb@google.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com,
 john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com,
 Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
In-Reply-To: <willemb.3797069e8d1fa@google.com>
References: <cover.1796594604.git.chris@chrisdown.name>
 <willemb.3797069e8d1fa@google.com>
Message-ID: <ayGYnLglOcwY05Jo@chrisdown.name>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Willem,

Willem de Bruijn writes:
>Please address the shellcheck failure in patch 2/2 (SC2154 on ksft_pass
>in netcons_console_name.sh), Sashiko's Medium finding in patch 1/2, and
>Gustavo's design feedback on Lore in v3 (with an explicit net/net-next
>prefix).

Sure, will do all of those in v3, and sorry about the missing prefix. It
will be for net-next, since 0d97bae9abbe ("netconsole: register one
console per target") isn't in net.

Thanks!

Chris
