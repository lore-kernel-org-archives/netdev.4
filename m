Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363861;
	b=OWwO8zz+5d/5l5k+lK9tN05aB3NfUZIBLLkz//MYOIGPCoM45eVBrG+6VxKVOyBG5oUa
	 gVKMUGOzCJaXpSTwNj8YPm5iBsPb1McJsg8dakV7YTHHS9b7PQidC8G1gggDcu+o8TQVM
	 wTIDd3MX2yulUJggxlG6Wj57z2GWpMxLjFCSy7m9i0e2d46Nm6g+Y9VZoXTg5i3yIn/us
	 hx2CGfCPyDV6VO1Nb1h29BT+RhDOOWfdenQH0l1BakS8QyBbObt3Lw+z78vXXkawov3we
	 mCXejJAO6cKPLmJ5M7DYv/rLaJc5EpjWzAgHykVy0WqyzDcsnOAV/DP/vZqz+HR4Bqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
	b=a72ZTufh55s1SLoHfDS/E9Urk8IomEv5zhdbaEJyyOBOQEA54v6uuWxMiKPochxWRvGw
	 murZPajPnTcEnD+kDaueb9/RnL3DLbV/ITZbrMGIc/1wWHcDlKeTXddWMzhDHMlxRu/Ud
	 dm4ekyJPl/Evzv+dKmU3PkxXokEoX7t/SUWMODY+HjV/k/EB5BfXvrQkr/ojNojpaj7Op
	 V1WE77E7qHnWEnB3vMs8xBtdWteqaksW6DEmeTdBhi9gzcy3gYsgvMfX/RK2HA863HfMX
	 mJTw7NSQPihuA1vA0NyD+zokql1ShwVfMa3sP59TCk85o3kG/twgs4uQf4FSbFxvb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAEB606A329
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAEB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so8815145e9.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363860; x=1797968660; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=dSc9w0ktzbPunTM6LXoicoc+AItVxd1YHTBhABkf+Zx9soDPYeadNQS0/7a9j4o7cX
         qwej7jj/Imiub00rm49gQ+QiQJTduXZavrGOTL90NUiG1t09t+8KTNAq7XzUpZPwzHcl
         YVkqDiMoOmP19bHSJWQvmTtqTu9xz9wGXW0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363860; x=1797968660;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=xEIPXuIDXr4fIBM10LcaizITdY0P40QEwefdi51wK22I4XRcPOQBXB7ZoRNxprhMN/
         pUsXZKUF6cEjwWWl26w48X1FD2SMSZs3//OsblCzdVxnLLg9C6J5IpdXgtxGLkT731fy
         W2hUs/DTZgGXMS2JWBj8MYw6hfqrhAvJHZTuop0cZnyn44/j7Yf+g3Z5QA3bzespoCFT
         sWrFUAXIDshwOrH4rvOTAMlXxgnmwxbtKUOkvo/oCB6s5uYiMIg0xzcRlPwdEcyCvTVv
         8/sawjyBZOuu2h3UFXe4ojVw3EZgtfhJEMv0/zC0+LkXRJAwKAGyuHf+h/1Y3ZHC1VBG
         dOkw==
X-Forwarded-Encrypted: i=1; AL+hErFqjVbGEKRU0ZFr9kjekO0xOXEqFt6l5HrD4tX46xhDpiMQHYtjfNPzvHLxokAs2j+GqGpE0+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5L/ZdeX7YTGrz3rBhBU0A2wAWa4L34CdyFHx7Q0VMYZ/9Y88R
	/lvAQbHw3k0F2UsRC4zEcIy69adexralD0/W+BNA/PMYHIOtMjW8iW2mAI0SH0MbGSM=
X-Gm-Gg: AZFdTZdqVhsF41Vy/5fLzJImqXoRrZ6YqpExC9jywlIFY+vRkhG2vo4XkUSyRGr3KNs
	LBfuM2Tj9zOND0MlB3vUm39AtijB+85+00uZFgqfhXk2bTXuLdW6zLKVrkEABueIlnQ9skTgAdJ
	AXG+q+Xt89pcvjdFmeiOtoDSNiRl0Wj4jrVdDLvFlpSI9FN/CI/xwPMmPSVAvHSpLQvU50mp40S
	FiWMzq4Pz568bW79SctKGMWgZAdyn18zGQoqyJ7+Y3VzsS7gyaSAPue2Rvh6GDvrxlpSQws5UkV
	+n2OERFwOZgt2brUNtUhWq35jYVi/Axs3DTwuWdls6zyd6Ngi0qfGxxYTlh19IeObYnRK4jkFOz
	FDFa9YjiqhdHNAN16AghGv/xuGJIbT9yRdJP0V8uq71NCFy6OMEXXyyl4N3FTZXR2e9qMDzLKKj
	8qMMUJmpAqwdxqTWktVDPZbap2toTqI7jE6rjDaTgvLItp7yiNMEiUZio0DiNcfG1ytp1YvI3DZ
	bOk2yUb6DWydfwtSVHDTKwbmnSagIBQN21WcMBRiUDOZCoguBA2cD4feB4kSroRQwVNVLmaq6IY
	098UfuAcWXXlSTyEL0EGEmUo63qO8rMXM/GOmpLIquGMbq9wwg32xF+uqySjD1RhgoDhze5ahkG
	thH74jAvJcisdYCHS241X7Vgvfj+DTz8PGgJEIOGz3MZEfZc8wUmH/j/LheIPuFkiW6R+7qi9WI
	axK1SZyR/TdW7Gys6MEIhkLghP5O7iLWRSmkK2TBWxoi8wQvX+CcnkP4K/Iv0Ll9F8NZ7LLpbcU
	HVP8JGsQFkqJ+TKbrxAGngEunbicv+peR1kW2xfH/w=
X-Received: by 2002:a05:600c:1c29:b0:4bd:906b:7e12 with SMTP id 5b1f17b1804b1-4bd936b1f01mr348675e9.21.1797363859959;
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm9735505e9.1.2026.12.15.11.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:17 +0000
Message-ID: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 0/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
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

Patch 1 leaves the target name out of the console name, as Gustavo
suggested. Every console is called netcons_ and takes its index from an
IDA which all targets share, so the consoles are netcons_0, netcons_1
and so on.

Patch 2 adds a read-only console_name attribute to each target, since
the console of a target can then no longer be guessed from the name of
the target, and patch 3 documents it.

Patch 4 adds a selftest which enables two targets and checks that
/proc/consoles lists the console of each of them once. Breno, this no
longer keeps the names you chose in 0d97bae9abbe, so please do tell me if
you'd rather keep the target name in them.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v3:

- Call every console netcons_ and take its index from an IDA shared by
  all targets, instead of looking for a free index for each console
  name (Gustavo)
- Add console_name to configfs and document it (Gustavo)
- Make the selftest find the console of each target through
  console_name
- Exit the selftest with EXIT_STATUS, since shellcheck warns about
  ksft_pass (Willem)

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v2: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (4):
  netconsole: give the console of each target a unique name
  netconsole: show the console of a target in configfs
  docs: netconsole: document console_name
  selftests: netconsole: check that targets get distinct console names

 Documentation/networking/netconsole.rst       |  8 +++
 drivers/net/netconsole.c                      | 42 ++++++++++-----
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 4 files changed, 92 insertions(+), 13 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.56.1

