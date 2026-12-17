Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797479594;
	b=epFfF1mXkGRpsrUzxCiVYMviGY3LovWmYDuKXJwJRggcmoVrOF1eZbBsP9WFD5sVVD2r
	 TYJ0m1YXh7ob+LrAIi+DMdOGUq/zbXR5kgLHabM/fsMQ5OWBzES9Botf/0XjiX1B+sh0T
	 n9rRU0st2ttzKdYVc5zBHUOeFSvFF68wgqmjwpRJtFnSg1cGL8VI6lJgEF7Y3n3q1c6RO
	 ghTDEVNjpoCT21VtA9rfQZ5tSAMTiA8QPfTZFos16Q8aoy3kOY7JtcpKGzPlzbNg3uUeg
	 KvUCs5qiTm+04M3gbbmejzxXt8p0du7nmb7edufOPX+pNQHTHnqRFuEW0KVhmOujVAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4h2ZKTQ9JnDCDyc9Z3cMsBg8KGHFiijoiiAtIQlGeI8=;
	b=AioZmNowWzal70GiZt1S9tagvwliKuje6giMhqyiMZfkKtyfqstBsCz1XD+kPaE00qLK
	 mjm+hBwS+fYtEiEjlGAD9Tuq5dVVxIvNgd29iBOFwDp3813cAp0SXXKSBoXNxINKf+cEM
	 boilkTwon5CYoLxXvYZ94ISK/ddGXNHXZZMwWyN1B0J+YmGZuXGpkjbPyWqBbP8WT5sgm
	 /db32PQVVsnuInTCcPt7WEpwiMgYZAoGkuvZ/he/5BDcuDB+zIZciFpOmi+l05BgJ62yr
	 FalDR+d8mwlIMj6nvjm9d96UcyUT4z13y8l5vroK4hMalhMt5q9dLpaUjEn07rMu4pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVcWXDT7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B907E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B907E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVcWXDT7
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-680956596cbso263874d50.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:53:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797479593; cv=none;
        d=google.com; s=arc-20260327;
        b=HDeDY/m8d3JU60NDSz9Jw9L3LZDMbviTnSRwN4LSxSctL6pE9x+pxRyHs84zLLU+Rq
         jtSPVP48KFdPAYAAIlS9ofjAtXjoy+2jM+udhmIND2rVxrojZpNNr1jLxmEeLDpZ4COn
         qQZKDswJ16Au+mlJt7As25Lkjmpu/Vqa/GxS6gytwQnjsT9Nq23lcwY2QoADllgKrmbO
         5iBIuUZ5syMyTBCntWlSzf8PLEei+6DBsN3g+GUX67kWOrZUAx8rNOy2AbD67deI1gfV
         cGm21WStSHQUetfrZjgvlu40cgKpBYXhEzR6O7aFPawUASvw0xzjBgjbECN5Y6qkr3wy
         7w9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4h2ZKTQ9JnDCDyc9Z3cMsBg8KGHFiijoiiAtIQlGeI8=;
        fh=yim3RAIyqbZqTjBGbFSj1B/nggfIo2Br0sscueB/kZI=;
        b=F/ZR0gH3vcRATBY4gSL9Gjy4ky1NvGEfR+s7IKviHY8EoXthpxXBc911McwK6PXLjd
         EzSvXO+vbyBBAKho7XBGnEL9wgIpsXuJYjXT0wjyZN20lQ1FzQdsVjKwLXcQsEGi00gz
         N5sXDAn7PHmxVD7EmQgWkayXhzojNqlhagcIswViMMWsbBofgBKcqidM/AsYohZalMUh
         ZMUZOxY7bOAY3lkiM9qNr4dqSwtJ6RmuimHsE9dHOzovruLOYUcWqAtPhDvklWH6Me/M
         yjrdzvfaXqcxQTEougqqpAo0459Iobb36cIxZqugl/mCE3X30zff/+RyAHuYJT9d/L05
         ZZAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479593; x=1798084393; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4h2ZKTQ9JnDCDyc9Z3cMsBg8KGHFiijoiiAtIQlGeI8=;
        b=hVcWXDT7x7CioB9K3oJHxb+IZc242dl6s4Z1chgRQ3lqhwLTUuuah63FfehWc0uQsL
         xFroEyv9SF8nV/mPEErWXbEkgoN9ZBkrfICjzeQ8yLgS227xU+zAPfTMWaw+fWwm8WPF
         FX4S1hVjcJCiigT3jt8N/+33qhLfhabhkKaFfEp2ZiYlX71wb2yrkLYIkHnJoAVEs5lK
         rERPFykObvogox3rP5H8BkJwxy52orOIUaNWgxDdXvHaFOHp/DlAeG5JySNk5vX/lK3t
         SjiBMXrbxOVxc8MqbnQRNKqNxCSRxIQkA77AcJMUxAdXkkftvQlGKzl5pP5B+NTkyIif
         MLug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479593; x=1798084393;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4h2ZKTQ9JnDCDyc9Z3cMsBg8KGHFiijoiiAtIQlGeI8=;
        b=0b0LeM59i3iSYocCkOebnMYK1mVHilZJY/qhm7w5Sisi1+iVwjns1g3KuX/YLXB0xa
         ryiMFopZf0c7zrxFDn3nagV7DqwTHMIR0WskU49mWDXKQyZ3KJgQaYwxsvGGaJH10cGc
         yN9dPndBuondllHvCAnuO6IBKDlV4pvFwVb8cgZzkatynM2+p9oYWFNQsi0M2U5hNdS3
         Aa959538E3lIVyzhSknfjdS/dXF4HVr4tzWDGm44gw80mvKCYsmsLKEMGIVv4OeJMXmE
         ilFw771Or5pLyQsCP+QEFERJn0pb2QVyM1o2Zo05z4TS07/gdZowmEmzcLeQVcNw5B9C
         o1og==
X-Forwarded-Encrypted: i=1; AL+hErFuMPMVpTP86HIRBJv5LkeKmEqDN84jqSydhWg4ErcSWOrnpGOt0xMbQnva2mmrv9M5pDsTsNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDfrH3SrXb+0Gh2QEYap6zOT84t4ovF6erZp+JAbV5S4XeVZhF
	3BQSYT10N2IlGLSXBqPfP2s5LnfIA8ks7y3H0G4M9QBCpbfr2mz60/LY2BIXdGWBvBJOkIVogZP
	05V+uhhWF8yFXJ1zQJnXPoYJexPj06vw=
X-Gm-Gg: AZFdTZcRlO9MssG1I1JGc0d8O6V8EPKKr8ATFgg5PDBXSjHH6Au7TQd9VHHyn1Orb8n
	Lac56c+LcKnwL5f6HiHcRWQ8mBFvWmple3aPaXnnboHxBku7meDlCLZzLixLHb2gsvwq78X8SAz
	xpt4HTM26RHiuAgb1bZGmsrmnKXN/PGi62aXGcxH+3Qxo1D+iiCGJmik+DsoYvxUuRB+TS+cVMj
	/5mEwMoDkrlMqd5ju+7AK6Pl4jvduLs6ECwDkgJ97O0ZL+S5CcGCo8Ij6ztoWlZXoXwj5hob23F
	BoelwAGh7JzhJvHueos7owH/R1JXqtzdiJ3QaF6NhxW9HxejRx3qtLqRD076aywx9BqVOqtJKsu
	EdcIpLpm4xwXBFevKyIraaX0aqe4H+UGNboGLwaV9cQTT3YTYUMA4fJ69Qg==
X-Received: by 2002:a05:690e:14c5:b0:67d:b54b:3cb8 with SMTP id
 956f58d0204a3-680bd4793ccmr238359d50.34.1797479592757; Wed, 16 Dec 2026
 19:53:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-kbug-l1965-v1-1-7fe3b3884257@gmail.com> <179742285833.3136.2028456935353499752@kernel.org>
In-Reply-To: <179742285833.3136.2028456935353499752@kernel.org>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Thu, 17 Dec 2026 10:53:01 +0700
X-Gm-Features: Aa3M54obnmp5IbbF0rxim6zcTuGoSaqquSGipKvyPvlEDpKNvb7_tRhaUg_Mu4Y
Message-ID: <CABjBT5UL5GTn077NZ=pQH1O1oxui+o=Q93mFOHS2RsQdA42EVQ@mail.gmail.com>
Subject: Re: [PATCH net] net: dsa: qca8k: do not keep a stale PVID as port
 default VID
To: netdev-bot+sashiko@kernel.org
Cc: ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	f.fainelli@gmail.com, noodles@earth.li, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 12:07:38 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this clear the PVID on adds that are not bridge PVID flag removals?
[...]
> dsa_user_check_8021q_upper() and dsa_port_can_apply_vlan_filtering()
> reject an 8021q VID only when br_vlan_get_info() finds it on the bridge
> master. A VID that is configured only on the bridge port is therefore
> allowed. For example, on a VLAN aware bridge:
>
>   bridge vlan add dev lan1 vid 100 pvid untagged
>   ip link add link lan1 name lan1.100 type vlan id 100

This is not allowed. A port VLAN always has a master entry in the
bridge's own VLAN group (__vlan_add() -> br_vlan_get_master()), and
br_vlan_get_info(br, ...) finds it with br_vlan_find(). In the test
setup from the patch, qca8k in UML on a register model, the second
command fails with and without the patch:

  Error: dsa_core: This VLAN is already configured by the bridge.

The other two orders are refused before the driver is called:

  upper first, then "bridge vlan add dev lan2 vid 200 pvid untagged":
    Error: dsa_core: Port already has a VLAN upper with this VID.
  upper created with vlan_filtering 0, then vlan_filtering 1:
    Error: dsa_core: Must first remove VLAN uppers having VIDs also
    present in bridge.

So the replay in dsa_user_manage_vlan_filtering() cannot carry the
PVID VID either.

The refused "ip link add" does reach the driver, though.
register_vlan_dev() calls vlan_vid_add() before netdev_upper_dev_link()
and undoes it with vlan_vid_del() when the link is refused, so the port
sees port_vlan_add(vid 100, flags 0) and then port_vlan_del(vid 100).
This is the same without the patch. After the refused command, without
the patch:

  p1 mode=secure cvid=100 svid=100 egvid=100
  vlan 100: (no entry)

and with the patch:

  p1 mode=secure cvid=0 svid=0 egvid=0
  vlan 100: (no entry)

In both cases the bridge still shows VLAN 100 as the PVID of lan1 and
the port is no longer in VLAN 100 in the VLAN table, so untagged frames
are not accepted into VLAN 100 before the patch either. Checking
vlan->changed in qca8k_port_vlan_add() would not change the result,
because the port_vlan_del() that follows removes the port from the VLAN
anyway. The cause is how a refused 8021q upper is unwound on a DSA user
port, where VLANs are not refcounted. I would leave it out of this fix.

> [Severity: Medium]
> Can a failure here leave priv->port_pvid[port] wrong for good?
[...]
> Would it be better to clear port_pvid[port] in the delete path
> even when the register write fails?

The sequence is right. I see it when the model fails the PORT_VLAN_CTRL0
write. I still think keeping port_pvid[] is better. While VLAN filtering
is on, port_pvid[] is the value in the default VID registers. After a
failed write it still says what the hardware has, and the next add of
that VLAN repairs it:

  bridge vlan del dev lan1 vid 100      (CTRL0 write fails)
    p1 mode=secure cvid=100 svid=100 egvid=0
    vlan 100: p1=- p2=tag
  bridge vlan add dev lan1 vid 100
    p1 mode=secure cvid=0 svid=0 egvid=0
    vlan 100: p1=tag p2=tag

If port_pvid[] were cleared on the failure, the second command would
leave CVID 100 in place with the port a member of VLAN 100 again. That
is the bug the patch fixes, and it would stay until VLAN filtering is
toggled.

Until that add, the port is not a member of VLAN 100, because
qca8k_vlan_del() has already succeeded. The datasheet says secure mode
discards frames with an ingress membership violation, so writing 100
back on a filtering toggle should not let untagged frames in. As with
the rest of the patch, this was not observed on a device. Writing
EGRESS_VLAN without writing PORT_VLAN_CTRL0 can also happen before the
patch, which did the same two writes in the same order.

> [Severity: Low]
[...]
> Would adding the same "if (vid == 0) return 0;" early return to
> qca8k_vlan_del() make the code enforce this, rather than rely on how the
> hardware behaves?

The patch does not change this path. qca8k_vlan_del() writes a VID 0
entry back only if the READ of a missing VID shows another port as a
member. If the hardware did that, qca8k_vlan_add() would give every new
VLAN the same extra members, as it keeps the other ports' fields from
that READ. So the patch does not rely on anything new here. The early
return would still be cleaner, and I can send it as a separate patch if
wanted.

I can share the script and logs for the above on request.

Thanks,
Anh
