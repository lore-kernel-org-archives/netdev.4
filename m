Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657046;
	b=b+8iln/DFrBxW6vBszEunmF6WYG6Z8ty6pRHFBsGh52iuTVLT+mpfS/KYjMraLUlKPBZ
	 lsFEjpvja4RhWXVRXvGHf6kLkrI3gDNhDxLO+QjIf07vlFDK2qCDusdZ7J5GsnWBoXNND
	 JKsaKHSIzUoRguaiTSB1pYsAtuI97RVZ3Xov392onyHdMn6tzy+OxKrvIrqvZ7+5tNoh0
	 FqLFpDpk8U0Yz0GYlMvOR5UXxMgtrdnDyISxccnGQeJXFDWGTPHNec8GHteYtVIOMiFTR
	 6I5CPvcHhzQ9JR+/DrkVP1QmADwj2B8AG+CbCy5+pxMH0YC8V7Lgr9E/wH9lh6o6hEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
	b=PwO/LK8O4lRqOuU1rrDw6bCQ3d/aL0cB/Z1yVEo8AwK4dYejfLGeJQeYaBIjFYxigITq
	 1y7Rp+qjyoiFMo4THKJCEqPiaUfbcwAJ6jMGfe7NbFnOvoqXn9yDe0poZDbMwoa1OX+ya
	 HyPTfjxR66itGSbZcpjyUehO9NCFEfiWbtoWGmD1DHGWNM1N3Zo1UKQXBn5+sEKzGf7e4
	 K5klBJuJHJQ1hnEbMYUv1+UeTGUMlrAKJTy9cjON+XbMZCWAKuob2ienh8Acfo7v2GYMT
	 VUV0KKNL5iglnwROMxwKe8yQNVAuRrcvmZtgB1GlM6i15u75pxNwD2jdQ0sxJBGtPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YXPdTQPv;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6EC606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 05:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6EC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=YXPdTQPv
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so2315259a12.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797657045; x=1798261845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
        b=YXPdTQPvqyv2iCopHwCQcAH7HDPIHmCOgL64HX8yAALfTUn60Tse6Ynb4sUgch9X8a
         C+m6n9CryihFKK+uQ85QQZc170EOHOdJYUsrYu0METRa/zzxwM9obhuwlMKeoCbJbQga
         Uv2m2gJcNKEkcsj9uqusZjo0eD/Xg21lK5jFbDZbzb0QE5ABM76iz0fL+5+cpdbftE94
         TML+/y1nu2T1dzaeBsPCrP3sSsncRzakASrFGGsKZxDQ9UGSTP5rBB3zlj3Xf+QYou1P
         NH5k0Z23cAtEQUTw0PKQmxTxYwZbthfUg6Pc7ecaMNll2rlFBOPOwTc0gwgSj5D4Rkk9
         cngA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657045; x=1798261845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Khw0p7XpxNhBHX1buWFRfRG05kQy01zY74aZOuBXEf8=;
        b=Ugqp8ZBpujEOouEPFv7g9U9GRKzt3YyvHjRxOBMLSdHJPqEyC/ca0mOhL5gN92BY4j
         3PKFDD+CxFE5sPMmrNeLwBi883K+tZIp9GXi5HQBQBpO00Loaak0vEavCg749ShIqPwI
         /RlZU4vp3JsVMnqaX57dW3xyq7htYeCGYDMguPi96WzeKfFW8nhXQHA0jUEZRVpprpnH
         U0me90x689VyA3dOknSuJatP05a3Q4Yyd73g6fQMjJwKAKQX8tiPjiRI+og1YdGF0YIk
         PfO1pifG8VeHGp4b6odcFzrBvFWxYFg4sDwhIl3vfWcuZmWOaCGr+bPrjmisIBIkTV05
         DiyQ==
X-Forwarded-Encrypted: i=1; AL+hErHT8G09iAUjCoL5asK6zNiBQWrHoBZYSBodlMMiSaaN45O86LvQnk16VcW7ZL610R0urwfnqns=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7hIXU10hK7GfE6VZIgX3lllSQkmslPfJ8SgES+thXxTko7v0y
	nsNrejZk0wRiwEFZD8nynOY4ou8Zw1KMf1OF7JT6G1SCFHT79vEkLLkgpt0QlUeTcC26
X-Gm-Gg: AZFdTZeEaQ4iLhkS1GP21VRLQSpDfs6td7qgS7sM2RlDCtJClMal1PzUM9laALNedxN
	zG36K2fx9rSfys+vw1Flww7swTKD21PPbQ7vJTqcU1TQYD5F+KoJwTIHS8qMUKvzwfcpDuLn4KT
	jnWAwY5zmzIrj5AQpkELbN6i7K/FDvjjxorTNWe/7tPcLLE+3m2KrEwdxBtM/InjvTOwfcSrtOl
	cqivjfS5CqcZhcHPkLbOZiz6C2is4OsNNObh4sc353OuYwuBaPDqpkqLppWkJgKUF0tOAMzNDKM
	eBmL2xyx7UkND9m00nD/Ppa6ufjzCr0+epE2jhkunYAc6qPgnnaPVn8ZDv+KNq+UXvQl5EYYdE8
	QFlSV6XBKk63A7v0fZm4q/Hr8//l1PTAYjN+VVH/otWcY5m5G9xigJH67AWCBKg/uKvyjaLZZHh
	YQn3FqR6k5b9u91AsHxpaprveog8jjA85Jd2k1fpNOCNNvVDFn8ft+FjCk4JHEsb6OEPGEzbJwi
	5waVYd1mI5sO6uV/yzoKDC9CjpradlRtnULzJthOE9lJwSXsKULjR+a7LSS3XwxMC2AQwIUDXJF
	rECtY4Zoep56hxb6QpnRQL3MdRGgrq4Qczu4inCbTzzjDLfWHVVtAUlkeaOgGaUtB7T6E5YbfuG
	X97E+AWsgyiLyEg/E7RYFGUs84Hf7UjyKZqw2kxtJDGj2AORokhof2rG7cbiCWUDNEDwKB1PdNB
	6Kw1x1zAebUJAJaCr64av/tNL1pMYONA2yi/UFPQvcRTZKW0tUVFT6ZA==
X-Received: by 2002:a17:90b:1d4c:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3b9b3abc5d0mr598734a91.21.1797657045265;
        Fri, 18 Dec 2026 21:10:45 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm1121897a91.2.2026.12.18.21.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:10:44 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com,
	leonardi@redhat.com,
	niuxuewei.nxw@antgroup.com
Subject: [PATCH net v4 0/3] vsock: fix receive queue counts above INT_MAX
Date: Sat, 19 Dec 2026 14:08:52 +0900
Message-ID: <20261219050855.188253-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

A virtio vsock stream can queue more than INT_MAX bytes. Return 1
for a positive count in vsock_connectible_wait_data() and clamp the
SIOCINQ result to INT_MAX. Add a regression test for both fixes.

Changes since v3

Patches 1 and 2 are unchanged. As discussed with Bobby Eshleman,
skip the test in patch 3 by default and drop the memory and cgroup
checks. To run it, find its ID with vsock_test --list and pass
--pick <id> on both ends.

I tested this on x86-64 QEMU/KVM guests based on net 8c702ac3974b.
Both peers skipped the test by default with 512 MiB and with 6 GiB.
With 6 GiB and both fixes, the selected test passed for peer CIDs
1, 2 and 3 in one guest. With only patch 1, SIOCINQ reported
-2147483647. With only patch 2 or neither fix, MSG_PEEK returned
-2147483647.

Codex assisted with the code, VM tests and editing. Claude Fable 5.2
helped draft the original descriptions. Claude Opus 5.5 helped draft
the v3 and v4 descriptions from review comments and test results.

Previous versions
https://lore.kernel.org/netdev/20261217001330.2669971-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/20261215201143.1215653-1-ryosuke@ikotaslabs.com/
https://lore.kernel.org/netdev/CAN2NGG68dKx9L5sezmDhBNizJVAMGUPEnY0S78---NLRa-frUA@mail.gmail.com/
https://lore.kernel.org/netdev/cover.1796693971.git.ryosuke@ikotaslabs.com/

 net/vmw_vsock/af_vsock.c         |   6 +-
 tools/testing/vsock/README       |  10 ++
 tools/testing/vsock/control.c    |   9 +-
 tools/testing/vsock/control.h    |   1 +
 tools/testing/vsock/util.c       |   5 +
 tools/testing/vsock/util.h       |   2 +
 tools/testing/vsock/vsock_test.c | 191 +++++++++++++++++++++++++++++++
 7 files changed, 219 insertions(+), 5 deletions(-)
