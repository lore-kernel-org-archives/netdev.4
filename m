Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417647;
	b=KhvLACpgJw4EXpVMwY20X4eXgRp7QK/esEXj100xFrArIYIAQy+bLzvEnzSYbu4OVelP
	 DzxcN/WqNCT5LKxrqNiHT3GD4PJh/YsVdIbWYX2QL8ao2gvZbsO3YrqouA2lb2p4W6rpv
	 2Fb4v8KXuzA3AWQIebuS/R4RKL5neltjQC6xYx/RItwNBPcmppDllu2pYExRaxN4fqKMf
	 zy0mIRyJeo4v0k2TJzm5y4mEaB5GQOhxdD7yXN4t2AQnBHhd3GvSlNdxuOp2me3hgerRD
	 q9dUXeJihaiYJHtQXLwh0GlMdLJ68iKocOuDtyi6gqvP2Op26EEJHRaWRHZbUVzK1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
	b=FXaThrCkICSkx0l5TVcjunHUSriHAZxgluDvgz5PGByXdUspoa4+o1vVezYKZgiTlhtx
	 ZxaGq775I4uYvZYxSZcBznuDh4P4CdGb68C/FqzUKCid/Fy9y/Od9oRAwzATf05+lvomU
	 et9e3V+jz+4IHxWU7se3IuPLYsoIArK0gJUrSywvqy8bBZSOSiiyLkkOdAqGhE2JwP6s0
	 t8MhnUD+q4Lk7nPK10QYnmrOj+F0xPJgm9d0JQXOq3kv/8xF/F54pNFnQ/76U0YbT1oaG
	 kFisT1qAmWxZyOlnbOeWiZs29jhT68vaZreAX5c04fQC3jk++4qlI+Ok2c/A02kmmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FC4606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FC4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91c1f548f87so20892916d6.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417646; x=1798022446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=hteEBqHJxTIkTaX45SP+gkIJDRNhmRaqd05vIzPGIfKJL7swbdSX2JZQTloQHB71Eu
         yt4LvUqMTgJ12csdCemUBA4g/99TxZvAFIsk54LlJDIvAShcuXfRb0Gv4SiUdUdxVC4P
         8P4N4QpVYklqZeKx27SCfNMsXEfDVhjSEx2QLmNyNSBzKFvdO+ELK8t2WtKZEuRqb4mf
         +SaNe0Ikhvgvic5OVWLQphYBU6AZkkEochAxaRuiTPppItyHqLvxThWvMmSb9kIpiabo
         evfribneaYeecDhl4R2LBoBRu2EkQSyT+rimC5Tvea7mWzU8pMK2vBGC8gOYnnsyBKXQ
         9ojQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417646; x=1798022446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=bYmfhDAplO8NMXrZnA8iTY+JRXHT79iB/vPRrfJaeOf6q+AIjNYdSGMgF9N1SsLizb
         8vUKI+Q1oz6kn/4f8iywqf60H/A2/YVzPkzAB2R9RcKRPHrTRZxuCXqnbjOvujh0jlty
         3//GUivrMGbr0fPzBehBkOiOKi+gdvXKQbGBrK2iyzeqBXcQQ5HJ55Ds8g1cNV7h2Pm6
         ueftnpucW9FxyBc1BgZryE1GfCygHSf/FVwdgQxZj0E45wwmcp7hfYQXwoBHEkvwS+qC
         EzfcHWdra1hwqb6SNijd8ltm/WkSAoSSglyRcGgUsPU27LHQUL1flFC+Lh/wzYIQFEi+
         y4Gg==
X-Gm-Message-State: AB4q+uF4y4Gd0opRynt1Qda5aJZowM26YrIxq8umcc7LCAekL3Qt5diq
	uBxDWqliGXS2GvxqnLp17YyBBTLx8yRyynnpeD9txZaG8FdbKCQmMBD9Zh6dpxCl
X-Gm-Gg: AZFdTZcwQMg7RCeY0Bz1x4oEeuKHBP7ESoPopuysHfQJ7WFE1QU8cL6N74vVx/IcjBe
	bvsU8nD0csSD7xaCUJQ/KghdzEWZei8ypB8y5eBPhdXiZAQtBVTLbXIfaV1rlWwPkEpQ7cu942o
	LzYUgonY0rqparj4f4V1BwWVACuCKPfsbnSu6me2Q9t/eFhiE8gwL3YM4zrZChX250rmDlVBJ5z
	BJmk+gNl9+ZDG5N8iHXqturZzz3kpIJ9c+uy2ZY1jUTlZZqFe/1wTT/WL7oTFT4vHKv0UPdnXA8
	MTeUH5HY5TsSFHA6XU+5EkLoiX9HCz+ixWXd4isIFoicuN3AZmVS1h1HSEP5vpJKJed4SoNlG7S
	62uJzRkjgrv9x58ApGrC2MpmRELHbqrzwm7BkWrYKmOc8hZ3ggZqXXueqyLxNP3Hdrspz+GvZvl
	wLQ9Gy8OnuWOdNPcm2datAzdR4mmFqyclc0RO+d7Sw2nATENeHSEA6PhncKE1x3Rg/6JTVdLV4C
	Ge0QN7f8Znr6Q6IzT0V55TZcXnvNaSK3CkRnn6VA2ZClaj4i6n7tt3kwOrw/N6Bw3shSMF/TFo2
	EPnOSRf8Cxzu7h7qcCe8YE5sHippUQPy2uKVzv9DEJ0Y9qvRDSf785IllspM+XPB19bvBrLJllG
	nkrSOyQ==
X-Received: by 2002:a05:6214:5d8e:b0:924:3054:ed3e with SMTP id 6a1803df08f44-924364cb9b0mr34970426d6.1.1797417646220;
        Wed, 16 Dec 2026 02:40:46 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:45 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v8 0/3] net: openvswitch: fix a feature leak on a failed change
Date: Wed, 16 Dec 2026 05:40:10 -0500
Message-ID: <20261216104013.2701388-1-houminxi@gmail.com>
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
Content-Transfer-Encoding: 8bit

A failed OVS_DP_CMD_SET can change the datapath features even though
it returns an error. Update the features only after the per-CPU port
IDs have been set. The first patch fixes a separate issue: an upcall
must use the same features for zerocopy and padding.

LLM-assisted code inspection identified both issues. The failed SET
was reproduced on the unfixed kernel. The upcall race was not
triggered. The OVS selftests passed on the patched kernel, including
dp_features and dp_features_recirc.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

Minxi Hou (3):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/datapath.c                    |  63 +++++--
 net/openvswitch/datapath.h                    |   4 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 157 ++++++++++++++++++
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 ++++++++
 5 files changed, 276 insertions(+), 18 deletions(-)


base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.56.1

