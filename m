Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609017;
	b=JJRki0G7yPmesqEGjgAOEubLaQgwLZcF/MYpwQQH7D/fanEJFFncJnGs285aM6ok4y3x
	 88VBh/rQT9t0h56L/VavlLuyYzJ3uXQK2FstmO/ez5yaL3l3LEXWdJvGAQnuZiDcqEawi
	 1wFCx2Mw4UrKLuvjJH3B2XrS7lVX/Jmqf9pt3kTAznHmwMIb2WdxkhVaYXwcIkW3MzcHa
	 xn7z7umNwKwGueWI134EnYeDJnalQpd1P8hFo0qSFjOO5u/I9hQ3lvn9JM2cbBTJz2DJt
	 PaU5+SvBRhvNfQLEBYoj7VawcEYkKd/9R54nlPY8Iy2KxISP7hOFef24M2GFhdRzl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:
	 X-Google-Original-Date:Message-ID:In-Reply-To:References:MIME-Version:
	 From:To:Cc:Subject:Content-Type:Content-Transfer-Encoding;
	bh=GiPWfCHIMSlnecAiMEf4HssqNvpT8gkKHAGYQ5BcPK0=;
	b=C7agDtEYPWYkTWB7DfTLh8+60/ihit7XJVKZ5Gg3ERs2sKTABYOI1BVzp/27ALTguQZJ
	 yuuzdQZECew9fyxE1fYJwsV2Zn7Az399vyOE6Y3k9lFecvRghTyQV3yhhIl7JgkjhNaT7
	 FC2nt6I6X9kDHDMHZl0x3Z8jPCjvTmdj5TMjHj4xeBJdO8Ymro17f47gDVso+zzesadEv
	 uz20jH/yH3hlNuz5G9OB6J45vXnoFchMmNq8R6T3uW1ehzlpTjJY5hl6GeRiCqY2t8QJm
	 DJMluvl5DFZJKXLINZGy4E/RJbGyQwSHbUFh2aa1EELvWEW6ZwJKyE8sfVdFCyogPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAfZjxU4;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71117606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71117606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAfZjxU4
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso532751eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609016; x=1798213816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GiPWfCHIMSlnecAiMEf4HssqNvpT8gkKHAGYQ5BcPK0=;
        b=mAfZjxU487KlwE5e3KqbAqzKH3IglW40YkKs9ygOb5yGPf/H5HK2nX0eSF/k/bxKo+
         U6Wc/JiPl8Ep0AwF5l1oGo8O/R1qoH7hx0tsJCG8PWSXHU+GOsgFrSfw6Gj8ysGyNhsN
         xez1qX1K9UXstXuAuhQ9upq/tmhrGUYIUIgZ5PHVSfhWUbwUDlLKInQ2ep0YSOiXqpVY
         oRrxCyI4tNCe2zcdJyHcf/vtlBMrpC6Wmsmr0j20Uz+srB9G4YZs6FWic+OW7uPHpU9e
         kVeQcOPXIQ1qblmujFip5q5L/Zt+cFkV02Z5ZVIMP07sFAhIIQUAIsGlp5yYtsxjvSGm
         iQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609016; x=1798213816;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiPWfCHIMSlnecAiMEf4HssqNvpT8gkKHAGYQ5BcPK0=;
        b=NjnxH1mFNfwZGD73IQ2PzDx4VgLzpEvWZ1Wx0EcavYCo0X46CYAfEr/0EvREXiklL5
         Km+pmIh4F4hm6gxExifxSWhtydXA5nKt1/qQGAwYLljpCWlYEjQvq7NQOSJPBGFgavHZ
         /mwEk85ADKe2M5xDwWS8Fm1gbcm/8DLv7TtODS5vEDpGgVSgNLqHNuS0LiWhVaHdIFwH
         HfdGfcIn7yWj7mjtrH5s5yqNRkhSBBxLX94ItshX7f7B+0YyspDgmMTDI/cnROjFugH6
         PKouAwPgxbwGgZ4pr/yfeFurqhrPPxv2sHUsI/VeEvw+oBfgYmjgM6LWoMMnEFmkxoPs
         oONw==
X-Gm-Message-State: AB4q+uHmd+sk9baufmCkA5rdvbJP3YejA2yjjPTOQyQjbDruPOroVPjq
	Jq0qCk/gM3fV+xyAC64fMzWH7gzOde6mQTDAhIeTDN/8jcj8Ad7Zy5jt9ava8TNnYTvSPeMW
X-Gm-Gg: AZFdTZfeMptLDnCXploEuNS/qrypiyDKL56r8atuj95Zv2YTl8CRxxWsNqq/uE8n2u/
	F/0Tyl730zaICfHNqxlJxc9OL64e6AA9svrijHGnZzJbfaDTh7ACpuSLvo27kvASAER/j+6wC+A
	GmyrPKP94gDkcgVNclNXXYpQEaUfApSqyoyB/K5XOHWwyJjnHCLm2woFDR8EB25PNm61BypApis
	X0nYX5uSQ8OLL/9dgYXY9lpBtfCvMNrUdOLpFmZXDOqKqKBlTOyQrpE5M02svpjnI6Ryib5LJ8J
	eoG7yZsQ07CFZ80fotdFg7m2YKjsUIcOayGeL+SvoQk9YT/vUx+gCAil9JgCiv7EM7lroAmgEjW
	1TB75VoRqybAnk5Ge/Xx5/8031Pmote9UUxApJhbR+kNS3GoH1zF2Lv1Qkuz7xQnWusRsSoYcTn
	CTv1QcMDLkmkcd+C7T4rX4AB/T/1Ss+wX+/BhXOWTbn4OPvDMkL0G9f1SkMZFBkAItTQ/Xnd78l
	J8pGO3LD3bPZsRRAeK2V466gtE6k+dsUFst7KtAr5dd/9aPuGlC/dpoGC4/UJU64TZPgD+zkIDo
	qZpoQ+rM/4+9uAn5WWOQJFRmWLTOKUH8WGLitdRl7dtVyQ==
X-Received: by 2002:a05:7300:6da0:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a71e5709bmr8057189eec.0.1797609016456;
        Fri, 18 Dec 2026 07:50:16 -0800 (PST)
Received: from DESKTOP-6D59KGG ([179.255.98.72])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm28954289eec.2.2026.12.18.07.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:16 -0800 (PST)
Date: Fri, 18 Dec 2026 07:50:16 -0800 (PST)
X-Google-Original-Date: 18 Dec 2026 23:50:16 +0800
Message-ID: <1797609006134.2d25b849f1ae.1.n0ps1edzz@gmail.com>
In-Reply-To: <1797609006134.2d25b849f1ae.0.n0ps1edzz@gmail.com>
References: <1797609006134.2d25b849f1ae.0.n0ps1edzz@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Zhou Qiuyue" <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, dsahern@kernel.org, edumazet@kernel.org,
 hangbin.liu@linux.dev, idosch@nvidia.com, kuba@kernel.org,
 kuniyu@google.com, kafai@fb.com, pabeni@redhat.com, horms@kernel.org,
 weiwan@google.com, willemb@google.com
Subject: [PATCH net v5 1/4] net: core: wait for late dst device RCU readers
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

Removing IPv4 or IPv6 routes under RTNL queues RCU callbacks that=
 release=0D=0Atheir nexthops. Per-CPU dsts cached in nhc_pcpu_rth=
_output and rt6i_pcpu=0D=0Acan keep pointing to a device until fr=
ee_fib_info_rcu() or=0D=0Afib6_info_destroy_rcu() runs.=0D=0A=0D=0A=
From those callbacks, rt_fibinfo_free_cpus() or fib6_nh_release_d=
sts()=0D=0Acalls dst_dev_put(). This replaces dst->dev_rcu and re=
leases the old device=0D=0Areference.=0D=0A=0D=0AThe grace period=
 preceding the callback does not protect a reader that=0D=0Aowns =
a reference to the dst, such as one in sk_dst_cache. Such a reade=
r can=0D=0Aenter an RCU read-side critical section and load the o=
ld dst->dev_rcu just=0D=0Abefore dst_dev_put() replaces it. rcu_b=
arrier() waits for queued callbacks,=0D=0Anot for these readers.=0D=0A=
=0D=0AOnce dst_dev_put() drops the device refcount to one,=0D=0An=
etdev_wait_allrefs_any() can complete and netdev_run_todo() can f=
ree the=0D=0Adevice without waiting for the reader.=0D=0A=0D=0ATh=
e later route-flush batching changes introduced another path to t=
he same=0D=0Agap by moving rt_flush_dev(NULL) and rt6_uncached_li=
st_flush_dev(NULL) into=0D=0Anetdev_run_todo(). The IPv6 path, fo=
r example, can queue a callback after=0D=0Athe initial rcu_barrie=
r() through:=0D=0A=0D=0A  rt6_uncached_list_flush_dev(NULL)=0D=0A=
    ip6_dst_ifdown()=0D=0A      fib6_info_release()=0D=0A        =
call_rcu_hurry(fib6_info_destroy_rcu)=0D=0A=0D=0ACollect devices =
whose refcount has reached one, then wait for one network=0D=0ARC=
U grace period and free that completed group. Free each group bef=
ore=0D=0Awaiting for the next one because upper-device destructor=
s can release=0D=0Areferences to lower devices in the same unregi=
ster list.=0D=0A=0D=0AThis writer-side lifetime gap was found by =
source review and was not=0D=0Areproduced on its own.=0D=0A=0D=0A=
Sashiko reported the missing writer-side grace period. Ido Schimm=
el=0D=0Aconfirmed it and suggested the fix.=0D=0A=0D=0AFixes: 4a6=
ce2b6f2ec ("net: introduce a new function dst_dev_put()")=0D=0AFi=
xes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo=
().")=0D=0AFixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_fl=
ush_dev() in netdev_run_todo().")=0D=0ACc: stable@vger.kernel.org=
=0D=0AReported-by: Sashiko <netdev-bot+sashiko@kernel.org>=0D=0AL=
ink: https://lore.kernel.org/netdev/179550368695.3135.12579094604=
954175182@kernel.org/=0D=0ASuggested-by: Ido Schimmel <idosch@nvi=
dia.com>=0D=0ALink: https://lore.kernel.org/netdev/20261125190113=
.GA421469@shredder/=0D=0ASigned-off-by: Zhou Qiuyue <n0ps1edzz@gm=
ail.com>=0D=0A---=0D=0A net/core/dev.c | 21 +++++++++++++++++++--=
=0D=0A 1 file changed, 19 insertions(+), 2 deletions(-)=0D=0A=0D=0A=
diff --git a/net/core/dev.c b/net/core/dev.c=0D=0Aindex fc8b79d60=
..88cca3728 100644=0D=0A--- a/net/core/dev.c=0D=0A+++ b/net/core/=
dev.c=0D=0A@@ -12018,6 +12018,7 @@ void netdev_run_todo(void)=0D=0A=
 {=0D=0A 	struct net_device *dev, *tmp;=0D=0A 	struct list_head l=
ist;=0D=0A+	LIST_HEAD(done);=0D=0A 	int cnt;=0D=0A #ifdef CONFIG_=
LOCKDEP=0D=0A 	struct list_head unlink_list;=0D=0A@@ -12061,10 +1=
2062,26 @@ void netdev_run_todo(void)=0D=0A 	}=0D=0A =0D=0A 	cnt =
=3D 0;=0D=0A-	while (!list_empty(&list)) {=0D=0A+	while (!list_em=
pty(&list) || !list_empty(&done)) {=0D=0A 		struct net *net;=0D=0A=
 =0D=0A-		dev =3D netdev_wait_allrefs_any(&list);=0D=0A+		if (lis=
t_empty(&done)) {=0D=0A+			dev =3D netdev_wait_allrefs_any(&list)=
;=0D=0A+			list_for_each_entry_safe(dev, tmp, &list, todo_list)=0D=0A=
+				if (netdev_refcnt_read(dev) =3D=3D 1)=0D=0A+					list_move_t=
ail(&dev->todo_list, &done);=0D=0A+=0D=0A+			/* dst_dev_put(), rt=
_flush_dev(NULL) and=0D=0A+			 * rt6_uncached_list_flush_dev(NULL=
) can replace dst->dev_rcu=0D=0A+			 * and release the device ref=
erence without a grace period.=0D=0A+			 * Wait for dst_dev_rcu()=
 users before freeing this group.=0D=0A+			 * Free the group befo=
re waiting again because upper-device=0D=0A+			 * destructors can=
 release references to devices left in @list.=0D=0A+			 */=0D=0A+=
			synchronize_net();=0D=0A+		}=0D=0A+=0D=0A+		dev =3D list_first=
_entry(&done, struct net_device, todo_list);=0D=0A 		list_del(&de=
v->todo_list);=0D=0A 		net =3D dev_net(dev);=0D=0A =0D=0A

