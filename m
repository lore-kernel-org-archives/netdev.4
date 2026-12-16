Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429117;
	b=uV/xDUVCGB4DaO0Mlel1tM2KCaLsEgEave9Eqm2nzaVlkL2Hzd/wrcOph7ZUGUYSo54K
	 sRNyxnwVUxVWeS+EK1RqJxL1VewoOF3is57fNmh4YdSJdk0KmsjtC5FMj6+6O3lDYQCYU
	 C2FGyXQHsBeCqqUoMsY1kmmZwKOydFtb4NuRwZYXP84cLmzYsb0flY/XtCX/zedcwAnLM
	 C15S2rx6S4kkWAdvLTboYzsFFM4sIlgbmfzPzcSOjawOqmpqGCv6MOrmMLqaRv+cz3Gix
	 UgFO/SRCJohISywFVi/DbNbKvRiWr6qe6FP+EFjHGxnM85OsDgFPK/7vllEi7T2VQ0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
	b=kgz0ujHDq1rbCBvlczICZv1yV5xOhow7fQjo4MjXQBB7S633wQSvtRdjsypFXZ66FYnX
	 iZVpmEczTbn/s4bcp/IJjKeh9UKGM96eCK62AzIBSq+Zf9K2fPHAqRu9k95n64WvTkfsl
	 Mi4xkfNgJSzEKO4oeRF9W+eemKkUkIXfg2+qeL35fA5HBV41y6haGOih+PP00ADHtvl+g
	 OefedPmoY1u+xWAs437jJPmCd52Z3ECjvB3nR316JTbAZ+mXSIKfwANE8Blx8kYKacHcM
	 Rq0d7AuxjT/IO0QQcWx8QP5sHzBDgwtk1kVVlGRRKU5UH5/iusCjOYVcw1lICsQjt+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVrBOX5Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C39606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 13:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVrBOX5Y
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c91e29ebaso239418585a.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 05:51:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429116; cv=none;
        d=google.com; s=arc-20260327;
        b=c/lX1H74xl9buh7hXETVO4zxwGY9Cd13wLEvbZpLmIht2urbBGD4eNFFmSmtVhGeWa
         I3oVo6upbiADAB//Yxr4plqWdLSWC+V9lwW7qInQ3pG+Cap7cIL1uREGEWaH+M+JH/J0
         JhC1KWeEiKOLliY9SnrHAbHSZU+fsLNFN3QoYWwLKFLFgSwYgBLskoerCd0SkmiKZZhH
         R4aJkBMwlAGO/FUugqc94H0MwtSUuBfeJlWrlJW1hRfiQzD8EdAyj6gQ0m5MICq4zkIU
         i0PlHHp2DxO29WCRJ0J/saIcoDTo+vHK+F0wdGd/Aa3eMPZvIf7NWdq9j+/X3Zg/0wML
         IakQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
        fh=fR0dWv4rU97BIBpSaph63sl0KMR1bajKvp/eCxYiFDo=;
        b=T8PnDnj2FK3r1S033CqiajiH3TZRpqkXjxPoQSl6CbBsEFC6OYNXBwcxLrGUyNQ/WC
         7ui6NGJ7blSiHVl3Qto71K7LZcHnAiVmq7uIVCMTzfDC0ktnMGdiIae7VwKCMuQ9IJ3z
         kGOGl49p+IUkILQqVO9TlBaxdbgOYsq+jLk+A5sh8ML8bhTcm/+4iXqHWDkk6UWQDZB6
         /RSo9LY3cRwJxl6Z3wtm4JJX9jE+pRmm+mfLMx2+wCYOborhhYLtlR+P0FEu1w30fiTe
         1BwMdCvGVgcZNS8dlFHFUAjU42SJCXQQonSxlQm7GUtIstNroEyrz5vPR2txomC3t4HW
         QLdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429116; x=1798033916; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
        b=uVrBOX5YjusgVRubfYa1WVE8d/BdSJ9TZ5hvJ4lIOU6WyEYcpaGRsp8nkNqwmSpmWI
         0lGedJPmxlfU379TuJaveF+ouzIdfkvMvDz8LBwkRSqvTvD96t35klCGFwbuZgHpX3O6
         QDwjY29rd/LF0io+193fZgwd1um+f/lSilWMcwj1Cu6r33tMGBQYcR5idsFw++7cshqr
         Aa7FQZTvDKNGXnQi7Cvn1VxjhLxAZmoj2TQdYO+SY/zHQI4bntAPAZ8T1sFRfvCOSExJ
         WVFDfIz3ytTmIVLyxqeZZZETHoiglRu8uHFvXaw3tFOmZj4l2akPul2yPUmb7r6I+TLH
         YaXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429116; x=1798033916;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HEYbtY2fPQ2WFInTCgDGKm+wptaVNjp+bQtFZO2L7bA=;
        b=l+tLRdR4fyAxMjc2iBMdfcSEARwy+Bu4J5FnpoFUhtWEVwGUw2HwYuQkCwUDhK4380
         FQrnvonzYX97My8U6H2hpuuWZXs61JUdu+IZ3vvAtzDQo+qn2BmG+Hjk32NHi83d0/Vy
         afkh09ZrEFjtAVXLsosYcUjHxUlnkXGzyvGHuckz8Y/c7Fzp4lU1fecCWbu8kPJMnsjb
         wD7c2qvZMuzBfKdp+/BkojibSDXG4Ag+STF2ISUuUoEC7hnc1NsM1wG22F7Rf5CUwpgI
         2uOlGo3K5TDMkOBF5JAaN8yIzl4t3EVk121OLl2vxajSFWjwEfPR51Eu+Q8qTDzL+duo
         DXug==
X-Forwarded-Encrypted: i=1; AL+hErENv1lF4lSzkQ0D1/0ThcTOT1bwlmIUomFMwt22Ec+NCSxd/IbmvuiOxmBRc/UV2xVS3PL8tz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIBh4LHrSQ8APf2StL876gPG02rkTuB8iwJ2C2gA1bNIgofCpW
	oA0XXlof9ySMHh8zB5QNx6HfCD723abaEUm9fdOOTv322rzvHuYJLytTUYC2DN3rqq4ATMuOo/6
	CjJOUV4ceLwNNqs3a4HOKQwttgw6m+15AnAs1
X-Gm-Gg: AZFdTZdyiefLtR7b68H9QHwMC0d5v84/M4Qw53cbJPe+nXxFOPDNg9gfQD7fMgjp1bZ
	X24ApAIO3b9poPnZxTUOehScXRqXPlf+6DTzhuY7kkzJ4IbTF/Ksg/RPyptjb9DrKxUTJs2Fhwb
	DApeg5tjxQ91pg2PZIZ+SJWYq/kpAFSdD6Lfd+0uofWlf23aw5YwF61LELjisxYxPq7kk1srrgC
	r/HOTqcWc4w/dR5+rO268EsAdHM7MS8XE1KEZtLTlQiKp2PAlOEWgtHqLz+9imIXyPtoU6qZP6f
	v56pmq+VXIovS+H9Qqt/95cWkcahP8uIxSx8TjB5K4vmsbx3dq0drJqddSouvZsJp/iaj/zeXPY
	5hTxJUp3Iv+MjpToKKbzRniDrbMWvBmLnmjIdyEHEEJsXhIUOheBmy7iSoEPG
X-Received: by 2002:a05:620a:7005:b0:947:8018:978e with SMTP id
 af79cd13be357-94d7c8acf60mr336784485a.6.1797429115752; Wed, 16 Dec 2026
 05:51:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:51:55 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:39:47 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yue Sun <samsun1006219@gmail.com>
Date: Wed, 16 Dec 2026 05:51:55 -0800
X-Gm-Features: Aa3M54rC1r0z69lf9lZ7ZSauJk_yR_zDJYWhxiX2UeEkVUJTNy6CSaqE7JSr6N8
Message-ID: <CAEkJfYNNm3+1sENbgSmXquvDFNrAjMYX6_khtEn4__LZMaLKMA@mail.gmail.com>
Subject: [PATCH net] wireguard: netlink: check credentials in the creating netns
To: Jason@zx2c4.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: wireguard@lists.zx2c4.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

After a WireGuard device moves to another network namespace, changes
to its listen port or fwmark still require CAP_NET_ADMIN in the
namespace where it was created. GENL_UNS_ADMIN_PERM covers the
netlink socket's namespace. The separate ns_capable() check in
wg_set_device_doit() covers only the sender, so an authorized sender
can make the change even if the socket opener lacks that permission
in the original namespace.

Use netlink_ns_capable() for the original namespace. It checks both
the opener and the sender for messages with an implicit destination.
Messages with an explicit destination retain the sender check.

AI-assisted code review identified the discrepancy. A userspace test
in QEMU reproduced the port change on an unmodified Linux 7.4-rc7
kernel. The test log shows no fault injection. The patched kernel
rejected the same request and allowed ordinary port and fwmark
updates. Testing did not include upstream kernel selftests or
physical network devices.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Cc: stable@vger.kernel.org
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
The reproducer is available to maintainers privately. AI tools helped
review the checks and draft the change and commit message. Codex also
checked the submission and rebuilt the WireGuard netlink object with
Clang 18 and W=1 on the net tree.

 drivers/net/wireguard/netlink.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireguard/netlink.c b/drivers/net/wireguard/netlink.c
index 1da7e98d0d50..1dbdd8640bd1 100644
--- a/drivers/net/wireguard/netlink.c
+++ b/drivers/net/wireguard/netlink.c
@@ -489,9 +489,12 @@ int wg_set_device_doit(struct sk_buff *skb,
struct genl_info *info)

 	if (info->attrs[WGDEVICE_A_LISTEN_PORT] || info->attrs[WGDEVICE_A_FWMARK]) {
 		struct net *net;
+
 		rcu_read_lock();
 		net = rcu_dereference(wg->creating_net);
-		ret = !net || !ns_capable(net->user_ns, CAP_NET_ADMIN) ? -EPERM : 0;
+		ret = 0;
+		if (!net || !netlink_ns_capable(skb, net->user_ns, CAP_NET_ADMIN))
+			ret = -EPERM;
 		rcu_read_unlock();
 		if (ret)
 			goto out;

base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
