Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595459;
	b=2DaweKPETI91PckJBJPOUE1ENkS52WF3DGbE5RgSFoopVzALCzAG8W4IyKGabNrOXDlP
	 yvpuF6slG3rJLSRo7Ue+Hn8bNK6G1ei9ftD4bttvkt2k25/5B+/W3mMxMBR1qaidzPE4b
	 lkqFes/pwwefYF2/kWhE85jFeZjcgdqzJSKk5ReFo42yVtqgOTMkZMRPJwFmY2W6ffk9H
	 EBj1tssJs6tOgX8i4sY0TU3bZSlaGhOzO6KU9zmk6+Jw2U9vIrCuppa+lj8gMFjNeApw/
	 Fjmh3z3qZkJm+3ONUlzLkwTz3iG//tSIXDTXJ7qQpeX9plGn25PJsuKF8l9a3vN5xbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
	b=qAipG+lrUsbh80RtJcAPxBgg1QsgOy641D5Z2A9EDP3JJZ2HVvX+Hzj7+QYKa8qIR9oj
	 C2rMzkM5Y9XM3zlIXsxs/J07UJ3WuWieIfFOYQLpOXvjp6sbG7bSfr+pfLVMPVZ0Vvru4
	 BB6yKILAY2U+FoYtcCM+xH1wHhbAMQ3QGfFvHU9FbYRazR/zkYs6BFRWcNGoanBeby86j
	 gcE71AmTSHIJtKAP5gE5CTtTWaMo2VoOz99fLw12SnzNKy4F1WR8xC5aoHh4mZrB0EEXe
	 IrZca9ySi/SPUMzgtzK+bodRp8ziKjWPudYKTrvDksBDurAiPcRIGlaJyyT+n1mqYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A785B606A330
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 22:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A785B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lNzjAKGt
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b2fc584e77so6249697b3.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 14:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595458; x=1797200258; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=lNzjAKGto25XNWn8qIyR2RzVMS22MZJLDr+2qbZAbnegxgrE06ZEzIFz8i8PgqpZ0Q
         jR8PctAoR3OfYMkrzqUfjhic9Z7H8chhFuaeWh/Rz+zLlzeoAVtJ48J6MOS1wXY0Mpvc
         XpiqUcQ/Kr/YtBOsXjMV5WvFlgirNJB474lHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595458; x=1797200258;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/AM+Eo/RinHMp8U3+FGNq0JQ+3G0Z7CfuWK6s+vm85U=;
        b=IqPjnvm38ilBthnFsm97IS2BT8oxtQ9Y/MYaGVZgPJxJ/5S5mgIJlQDbBn8TeM1iNF
         2vGjSPT60hDvvVm+9aK9Zr5J3WCs+6wFa1sdRCm9F4GMYqG2a6ARm4170rXpjCcfwARO
         eHIMzAEuENdnJh9t/CMEvd6+Lejv1/Nypve5fPnmlFNj6Rpw18KmOLKBS6QHOYL10I9O
         PkOPLe77I0bVnKEcmZasrwyk1+5j4BANonqc5omjkqqk+8rSxiq8yI0DqIcogmi7Ru1W
         rs4Pwm8Kw7EEoaDAPL0HEF9HbQysRlbVMMCeuJZFVNDp6MHpjg3SfhY1RVzmr0ET/W2O
         T60A==
X-Forwarded-Encrypted: i=1; AL+hErHZKogaQVa/D5yETkeKK2eMiXMncDSi9Pek0wcy5wyeOiAE26I5YCuCjVNrHeq641qgvkPX5tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDtEVfFtWSnKVw7SM6B9fq3iHLH+In7WNrbxq52zJBwsTVQLWD
	11MwHiLt9Dnh4wtNpcgZ9NBc/5T0nccfZtmZhcT0bHO/u8BopdbBx/I7qjDFFMNMfvo=
X-Gm-Gg: AZFdTZfspcrucw2dFxN/94AmAz3rrMGbIcScEnrvOgetYcOuCEM7gTEuApyIv1Cm5Ye
	JwXLX1cqpyYTvF+ET3vhq7vmA7IYxWl2GfmifodFicKIBPWs85QYbV/elxLi9N6/uWgy5VEVsLq
	XX+CJK9fqfS4WTRQUrsA1jSjAuuZhkuowVTai8i7J868PdoFpdxzrQkotjJMAdSSaYNvZvNVbIT
	67puV9O+BrZHo5oHDdD06IkNBU5/YMi/ktCfEfbQIJbDIMYeO7+w4DG0ugIe7ww/UAhFaTTjXI8
	oDXzqHL6J5SY+qWU+xawFkv7pi6ZXqo+j913qfzutMZIxhO0aGDkgYm/qSx6wLJNnyvGgpmSrF8
	VvUYf9EAajFSnHwjlGB3jXOpNdZO8eF05XGwDgJ+YmworH47cx8R4ttmK6GiDwjP6XhybrUU5j/
	5TiBKL49vgFQt+vzHPsyZayVAWABX95b7opzzxJvVHJCPD8zv2pDlnCq+6kfL/uDeOEaBr69l+b
	ku1y8FrF/Zr6+AjKGJ8Ovuh5D0io8Xs9XyET7uCAM9fa4ywFEUCGowfUmD+D4mZzSz5AOVHEvh0
	3BYBX+w9voCPbjVZeP/ToGn5iIY7zowuvgFeVU3yW0xKsn9xgE0jazC8LRoVgX6O7dx8pSz5kfq
	VYbrQQ+VUp1o+GR4gm1bNlcPDxy9CmWPAmkYmOI3+BuFYnQY1ng711N/gN0XXd/fdOl3SMfjLB0
	RhyxLYS/oQ/dMRuKf+b7zgzyGVqBVpYpDR6zWP7t2YWLayiWqCOHkqwCwr06DPxV4nKauq7ksGE
	lfJs0i+kfXvjJmXkNjIZ1oCgZLZRRqXFy8wZWcxn1fU
X-Received: by 2002:a05:690c:584:b0:8b5:5b0b:9061 with SMTP id 00721157ae682-8b660df4564mr33569107b3.98.1796595457641;
        Sun, 06 Dec 2026 14:17:37 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm36666957b3.44.2026.12.06.14.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:36 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:35 -0800
Message-ID: <cover.1796594604.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] netconsole: give the console of each target a unique
	name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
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

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 gives a new target the lowest index which no other target with
the same console name has. Two such targets then become, say,
netcons_target_0 and netcons_target_1, and a target with a short name
like foo is still netcons_foo0.

Patch 2 adds a selftest which creates two such targets and checks that
/proc/consoles lists a different console for each, since no test looks
at the console names so far.

Breno, 0d97bae9abbe says that names can collide, so you may well have
your own plans for this already. Patch 1 keeps the names you chose and
only uses the index to tell them apart, but please do tell me if you'd
rather go about it another way.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (2):
  netconsole: give the console of each target a unique name
  selftests: netconsole: check that targets get distinct console names

 drivers/net/netconsole.c                      | 65 ++++++++++++++++-
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 70 +++++++++++++++++++
 3 files changed, 134 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1

