Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227155;
	b=ILsBmmh0Amfo0uMfR/ykqETftPmAbezZVbWHEMao5pcFEXKLiKo829LxvSS7O/t9+E9n
	 1w6vROmI43oAChvkkIWD0txFdmodsiSjhbBL85LHCkocahwmvaWdGCBaaqoIkBI9Pdq+n
	 OGkDoE/X4g5LgIo63HVUishU3bKeByK2mITbVeqrh/h/RoG4eqnv7OdxdfekW8re2bLS9
	 0KNefCIUyg+9MwVxXOkUDrqTk/vaeGTB63Vbx6nshmtlAHOuHK+zDw9QNuGyJGCvrC+bD
	 H6kxkk1KTgg8ahwbWbpqUx1pOI2ODsQOEtOKVqBeHA7MZnxTx4BF3aAXjB3LHa/YctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8ubwPx+jIBaYpiJ1iR25RVWbZlUd5rBvfNcM3Q+1+Co=;
	b=3UWcIED4TDgHf2TcT4Z4J5hX7os6d6/1CUGxpGNk2S2Hla2SVslsP/MNV/o0lrr+GTI3
	 FzqmZSf4Ef3xtuVMyQiUCx/zcx5hUZmFqntImX0dsL1lUw7qRmi0PysD4em0ROmiwfVi4
	 cyJjArS8P94lXPNtBQnym9h1gxliPEdOiRNNzV3EaVBBCj3/cozoGnVV+F03xaQrhNOUb
	 ar38h7105YRUQ/kptcqtwYICI17sSN6U4OLs2OyphmgFaS++lEIDK3gvpDnbLBrdkWWCU
	 ijALVwXE6GjMJhuCV0cdH7sCoBD1w50aA8AdEh4bfwIkPTVQYj8ymUaguXeaAFLUjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUm4ymeo;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA8F606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUm4ymeo
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so3996953c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797227154; x=1797831954; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ubwPx+jIBaYpiJ1iR25RVWbZlUd5rBvfNcM3Q+1+Co=;
        b=ZUm4ymeojsJvyCESeSKCpy8RhCzR7f7ia0gUzzicnsSIU4sXZ2EsHIvS3oIbHqh/3o
         mkADk6uATG2AxusmmW60H3v7GABqf2HPKZZ57xbl9FmbIY/Sqzg5lR2pcs4aP0hHOilY
         W0odkVZFcnynGo4o1d+Yw/94U2r1TTVMImanPq4TpqeeZJPGFMxWDeF6d9xFEpNjOSJR
         eYTVyJfO5YLTIjjQFFVi/4RJ5aAeFTdbG/BORaUW8aNneBdXRb4Hx2+uZbPpuytZxmsP
         SR1EljSfaHahT1BEU1Wnxub4F71tFyUOw1nJgmppo6o3ESKPkHZ7jak4a6m8aUE6dTaU
         /rfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227154; x=1797831954;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ubwPx+jIBaYpiJ1iR25RVWbZlUd5rBvfNcM3Q+1+Co=;
        b=uzKT3YdNM7YsVv94/vokko/09CLQ/z0U2BE2y8YlIHUnicWHjTcWGpbmlfUYAgBELt
         +ArFfdZSu4tlCQuUdna71pwT1yc51i7eWM09j8Wv8YYNJcTszZM8Pvv8K20uPLcvj1tX
         RRPm5Ar0l8D4T65ZJzsU7Cwh9i7Oht5fh5BpmyF7qKaaj0IIt+/pVe4dXaZ+5U8Aiwwq
         Xf12PKlmVIXgNYeWDeWsPV24cgUCotvjAwX+aCZC7MxQQKm2dDQqGmtZGbi58ihGls2X
         V/qWFzD++Q2z71KIIls2+O0OqDQeiafYeVbM/lG5cqbDyFKjVfy5BmHdDxHiEXNwkFf0
         EXCg==
X-Gm-Message-State: AB4q+uHFtbc1TweHdv8SFpfKRMN14zxEDOQEAn4tYDcdidGlYmRFXHAv
	KCoIFN/kWQNjNODUpZQqnT3i3uI9p3kOHDKfjQ/S9eIWc0Y0pJTSDn58Lch0n4qN3sE=
X-Gm-Gg: AZFdTZfFUJFnU4mAKxucAbG7SrordHZRCi5ROGMw1HMOgbr5acuYPIXLAIIpzIJ7A2+
	DpfToCAvpeyjZ3YR5mRqealJ2hBq1Tsq0W+D066J3EzklxxlRh8K3Q7maQGo3W5AKQFlKvyxPxT
	Jep6P0I2rMBZZFKjcIShlrNTZOrZh099VXNmoacc6GADlSQSd71TfV4lrqJ+Ps0dSZPBxr7RC+P
	hTCu8HW1PdfHl3t2D/YYcVCU+//q2gDpf/IIFPfxbHaWlqctohXXsRW1CudUOKb85fSOMrRnqob
	427OLfx+NunHRdKwebSo40HzyO6BcFavnWsi2xy/dzQ7H/GNInEy2ON87OodqseQtX410x9Ifyv
	2rtRMBnOpSbq5ij+jUtjSrqbCpcSO0Ay6axadle1ihn1tpY792JeTeDZaaY0BRal6a9qJ54WXrt
	lAlAWcvKOUMvHwk/oiXFEpvqcr9SZiObhT4ZrWmy2ZEdvqCsRzZeETAQZGFDciSzM7j4Qqtcgkx
	Z4LCX5Y625NvTKJCUq2IM5807v47RLKknF62Tf+lQqu7IL+JRJ4MfP14l7LSTtnQ/T1xBi3UhD5
	95KqQ1mTklvqO9Prs+caaaCqksB4G9H4ft6U3TtneT7qONKdsowlewRK//4=
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389f63cfcdemr5899025eec.19.1797227153788;
        Sun, 13 Dec 2026 21:45:53 -0800 (PST)
Received: from patch.eml ([2a0b:f301:421:223a:bd34:6c2b:9c7b:8fdc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm40096726eec.14.2026.12.13.21.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:45:53 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org, dev@openvswitch.org
Cc: Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>,
 Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Vega <vega@nebusec.ai>,
 Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject:
 [PATCH net-next v3] net: openvswitch: keep the CT limit RCU pointer type
Date: Mon, 14 Dec 2026 13:45:31 +0800
Message-ID: <20261214134531.279131-1-xuyuqiabc@gmail.com>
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

rcu_replace_pointer() types its temporary from the replacement argument:

    typeof(ptr) __tmp =3D rcu_dereference_protected((rcu_ptr), (c));

Passing a bare NULL makes __tmp a void *, while the value read from the
__rcu pointer is a struct ovs_ct_limit_info *.  The sparse build from the
report (v0.6.5-rc1-94-g0d159c10) says:

    incorrect type in initializer (different base types)
        expected void *__tmp
        got struct ovs_ct_limit_info *

Cast the NULL to the pointer type so the temporary and the dereferenced
value have the same type.  Giving ovs_ct_limit_exit_start() a typed
return value does not remove the warning, because the macro's temporary
is still declared from the replacement argument.

Other call sites that pass a bare NULL see the same diagnostic with that
sparse build; changing the macro or every caller is beyond this report,
so only the call site it names is fixed here.

Fixes: 403f96c32c9e ("openvswitch: Fix CT limit teardown use-after-free")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261206192628.ueMIjtzc-lkp@int=
el.com/
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
Changes in v3:
 - Cast the NULL replacement argument to the pointer type, and describe the
   sparse diagnostic with its original text.  A typed return value (v2) does
   not remove the warning. (Sashiko)
 - v2 Link: https://lore.kernel.org/all/20261208223639.82501-1-xuyuqiabc@gmai=
l.com/

Changes in v2:
 - Give the helper a typed return value (this does not remove the sparse
   warning) and move to net-next (Ilya Maximets).
 - v1 Link: https://lore.kernel.org/all/20261208202112.54949-1-xuyuqiabc@gmai=
l.com/

 net/openvswitch/conntrack.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/conntrack.c b/net/openvswitch/conntrack.c
index 1d7584b44229..2b5f6b9ec567 100644
--- a/net/openvswitch/conntrack.c
+++ b/net/openvswitch/conntrack.c
@@ -1634,7 +1634,8 @@ static int ovs_ct_limit_init(struct net *net, struct ov=
s_net *ovs_net)
=20
 static void *ovs_ct_limit_exit_start(struct ovs_net *ovs_net)
 {
-	return rcu_replace_pointer(ovs_net->ct_limit_info, NULL,
+	return rcu_replace_pointer(ovs_net->ct_limit_info,
+				   (struct ovs_ct_limit_info *)NULL,
 				   lockdep_ovsl_is_held());
 }
=20
--=20
2.56.1


