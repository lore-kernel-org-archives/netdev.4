Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613072;
	b=e+H3zO7wdzQQIUivQKlBWQhhNtcnZRfhReK2oODgo3/2jtn3CFnCU+s9bNY8T4RULjlx
	 rCyATBnNpDp9WdtJFsCCSky5A3H6FN+cwJqBXh2RcokWIdD/z2VDygmwXxrAtk1lNM9dW
	 L8Ig643zEu5RfJL7qSu0WFGfRKwHeXHdQZgE4Quv7icpFyVu2QCSatLaDUDRP/f/m8yk6
	 wX3YqmuUAYvB0l2GRDq7sy1Rlrnye6q66wWXbQWiEyjoZlTUKL/BRnYa2s++LhkueiWT/
	 AKpzkERIEO0jonv8K8J+g88FFwE0OrJSP+vbVUDNPs8C23i71lYhzj6wdRDg7cg9U7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=iRyWjglbF6roK1BlG6Iau0Y9ZylnanIGviJr3ZmqQAI=;
	b=d26nS9lksBd406xiNVNmAmO4+XVP/VfhpBFn/itmcC06WRBRPosATq6A3LKucBd1vuDb
	 awVKfjVtD+FAaikAKSk0FmZLR5NRIGmTxvXWIJkw+5e9AyfcS8HgmTPanb/mY0SJEfIyc
	 JNGBSWQXjqbHrLtzXUcno8z6UVQexh/lb7ddvyeXhirM4kmHnlmV8LTmPJjnXhASn1daH
	 QbZ3Y2ivOFnUT4ik9cdPzDCMxh9RfEWu2cYWjQSbAESRgiZt75jb6WmOKZQFW4ZawqXwH
	 MMYBRQ0LMtat2tbAPO6TLtobuAeHw4isFZkQZ8gz1gvEAIF6XCHqd0UMZXEdbNk2Aew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APhYyDKG;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11858606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11858606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APhYyDKG
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso2098044b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613071; x=1797217871; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRyWjglbF6roK1BlG6Iau0Y9ZylnanIGviJr3ZmqQAI=;
        b=APhYyDKGwLmlShbMdDrjkHV8iNVm5WBICY4G48E0llHh7huVd0lIMceTAXddFnI+i4
         XqcYm4jps6Zyv6HSW6dWovdmbBsnS7svoSzy+EIXLWlUnWnH9gaTAl44g8vmTSfFblCq
         +KcxSumkMoAY6BNeRVyhcp1GzcvqBqj+W6KIXFKSbM4f45ci6DQTTQAGdTt9vk8+hCBr
         fuIYryC+uxMZjY84nj3veKb2YRf8yck4hd8c3vd5Ld8vKFLSHEF9TkvPuVf850h0WPGj
         S99M5uRhHODkl4szeGOMjUyDc/mY7fhbhspN9CVWz+0xcm3V1ObzekGCOu54VVi61p/N
         g6jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613071; x=1797217871;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRyWjglbF6roK1BlG6Iau0Y9ZylnanIGviJr3ZmqQAI=;
        b=LTkjoqGqnnvsrQZEeYXlUWZj24MujSypBA5ar3Q7ewz7qP5PNi9gKifs/qvWO8JRV1
         Sdm6zCbXQu/0T8jMHkWZBeBxwbSl3pTXlN0SIe7ySjMoPylsi0/FdrJrzgVHuWqNmdrV
         FQSdx0Q/HHl3KrA280GShHekRzU7MPiFKI6ahGj0ck/RWhimIR3yXrozOwI1DxatDXmk
         wfv3Zr9QQmPqxbCCAYFvJsIfdGDeh6b/UEt0SaLr+ye36e9w5N7Nu/MmJvpc9bMk69+L
         UOIZ99AGJenwOnrlQGuu+JqOWP72OTeKe4NV2Fi/ygbmmddeQ555VEJMwAzDE10cWFpz
         bUiA==
X-Forwarded-Encrypted: i=1; AL+hErE43FZW+A6sGWIxzbnwFi83bUsGCrBvFVtXQA9zvLSojS68BvTgc7wCjViK20WSZpiDQ7x789U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEOTUal36YfNyoGEM91DXR5tmxxAgTNbaIW+RNqTIR5bg4KFdV
	6WkTiGplGYZbB+UwF4N9aqiLcgcsg1wb0c3hSstcq558Qcnkieo1IYOw
X-Gm-Gg: AZFdTZdY2f1kiOli60RlwKnJWQPP4Hv0ql+mj0oXb+rbLJgIGzE9MPMpyWNDmkBnMaP
	GxmwvRWGR4EFXlgKZxvfhF0aK5BFPA5IcM4J3hGUqHkUdZs5QCpFLUpSbWidujsKvtEJN6iHoBe
	LzTaZEF3+b0YbWJy5f2Abn6TSPZ1Gh9e88IcnH+sPUfLYEwqCkMeLFb3eeUEYTkUtoEROPEUgVS
	vF1S/vYbciqiWwNRw4lRnPr6wKGi7dEfcQHLSd7UiPMi+sLHe2LOKslvrxdOmdgX5+n1ZnER92Q
	TqSqwdJK6SN1FcbywSMAbzob5c8EMaUw+/XUDMpNW/4WGJmTOzuHOqZiC8wrL/ZNEoT0/VUvHvr
	BnwU//LZrEY6Z8kJoGO9UPFgC3tw2lYhTu3URXZhFrJxvvoqqIgQk7k64zSQ0bXafgp+eP6LacY
	ovF8mKvXICCfaVNiViiaxCmCfbL1leKpTf6mIh6dN9lNmF4BQIRMhL8YlqeAYHA3xWeM73/825k
	ewb1PVG9Q4A6igHHw3YyEwDr4l6mPURa9Ts5hU5iBKnMbT0HqXD0LAn6+1D5f/L2di74Xs+iD92
	wNfNeWOVXYdigqvJ8J0OucpnWXm9yDWSw2acHTjxvb3v2daq2E4z9w8=
X-Received: by 2002:a17:90b:1c01:b0:3ac:b764:8521 with SMTP id 98e67ed59e1d1-3b5cbcbe47amr9419725a91.38.1796613070843;
        Sun, 06 Dec 2026 19:11:10 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1a929f8cdsm789941b3a.14.2026.12.06.19.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:11:10 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] net/sched: cls_u32: fix hnode UAF in u32_change
Date: Mon, 07 Dec 2026 02:59:36 +0000
Message-ID: <6f11cb528311461d8509dc220a21a306@kernelpatch.local>
In-Reply-To: <179637065896.3146.17927365221769258223@kernel.org>
References: <20261201075058.64049-1-alex000young@gmail.com>
 <179637065896.3146.17927365221769258223@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for the review. The hnode reference is now taken before every path =
that can reach erridr and only for non-root hash tables.

From f1ced8382a5f220f9a9cc308124ba4b63d126650 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Mon, 7 Dec 2026 10:33:49 +0800
Subject: [PATCH v2] net/sched: cls_u32: balance hnode reference in u32_change

u32_change() may drop RTNL while loading an action module. A non-root
hash node can then be removed by a concurrent RTM_DELTFILTER, leaving
the error cleanup with a stale pointer. Pin non-root hash nodes before
any path that jumps to erridr, and drop the pin on both success and
failure. Root hash nodes remain protected by their owning tcf_proto and
cannot be removed through u32_delete().

Fixes: e7614370d6f0 ("net_sched: use idr to allocate u32 filter handles")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
 net/sched/cls_u32.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
index 91f4e6458785..666013c983c2 100644
--- a/net/sched/cls_u32.c
+++ b/net/sched/cls_u32.c
@@ -898,6 +898,7 @@ static int u32_change(struct net *net, struct sk_buff *in=
_skb,
 	struct nlattr *tb[TCA_U32_MAX + 1];
 	u32 htid, userflags =3D 0;
 	size_t sel_size;
+	bool pin_ht =3D false;
 	int err;
=20
 	if (!opt) {
@@ -1122,6 +1123,14 @@ static int u32_change(struct net *net, struct sk_buff =
*in_skb,
 			return u32_kid_extack(err, extack);
 	}
=20
+	/* Non-root hash tables can be removed by RTM_DELTFILTER while
+	 * u32_set_parms() drops RTNL to load an action module.
+	 */
+	if (!ht->is_root) {
+		refcount_inc(&ht->refcnt);
+		pin_ht =3D true;
+	}
+
 	if (tb[TCA_U32_SEL] =3D=3D NULL) {
 		NL_SET_ERR_MSG_MOD(extack, "Selector not specified");
 		err =3D -EINVAL;
@@ -1216,6 +1225,8 @@ static int u32_change(struct net *net, struct sk_buff *=
in_skb,
 		rcu_assign_pointer(*ins, n);
 		tp_c->knodes++;
 		*arg =3D n;
+		if (pin_ht)
+			refcount_dec(&ht->refcnt);
 		return 0;
 	}
=20
@@ -1235,6 +1246,8 @@ static int u32_change(struct net *net, struct sk_buff *=
in_skb,
 	kfree(n);
 erridr:
 	idr_remove(&ht->handle_idr, handle);
+	if (pin_ht)
+		refcount_dec(&ht->refcnt);
 	return err;
 }
=20
--=20
2.56.0
