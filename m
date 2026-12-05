Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490837;
	b=yFZtbHwjhqEvEQoTq51TJ5pWuvB9OQ4YWwby5f2fpsHffhbtTYvXMlmGCRzjRWTO/d2B
	 yV3ismEbBzQdcZDWWk17UsDl3l2jkO1Kgm47/SoO3rUp5cKnp0UGIS/HH5UEowfCTYbfh
	 chRAd0l5hyzesgAOrRafPb5JQi5L6fYAyg1vsNlSL4bh0zpLniPJTrlEn+6mVk6Hxg7g4
	 qpxGZAnLT91dOgnDHSEHM/CKB6IVFtH6flWVj9yZZX8CRRRP3ZAYAQnochoDu3cUnXhuu
	 DmBe7BkA6JTmFRxzAzi3C3KoGQHOrb7jIlUNT4lpV2Q71ErAqMWyh1cxn1NzaX4gBxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:MIME-Version:X-Received:Received:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
	b=TddtEw8laDEt1iMxjtQxfUkMLNiyOvvii6QLiTVty7IB5wTRja8Lo8q7p00NA76W0XsT
	 6HKvRtB3bmTM0k1CAQntZOVQHQtDhrussZcdehU9XYCxRO9KfNUxRvytNvo6mAVPhvhT9
	 VPnl46jJ7sVCeu5CMwbKoWHfNMJVlTHOoG0IcwmhA/XiGHoof5ta2yQamKQjgoNHse//N
	 bSUDpvuPxIegSS0InLMRXrdtvNeoc9JONp79zOJfj66eUPkGbsTlEKNN35eqsGCmrVYJ4
	 QXfL9jEIY+esMBVmx4UVQcKU3KmvKHGbtIGLljFKFj+UVFU7prCNcROTyRYjBJ5SjeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1JdCXUo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD84606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD84606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L1JdCXUo
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1188760f8f.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:13:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796490835; cv=none;
        d=google.com; s=arc-20260327;
        b=k9lmsFFImdI9OmByPSpWeBwGGClEGHXUcGMFlbGMWEhjuGZGGTQ1GAT2iW5yvD0n4n
         bkyjNN1AAw1/Dre+dAotuAsg3qFW0PMlfsyRGrBmk9GJa2K9SySqxXzL9Tty6DppU3ih
         pH9y3+reoq4xMGaoixbi7xLRgz0tCf5MI1Fz2obdLvt3JCXLHD5Bzz0oN63+rwmJjW4m
         5QuiOVRW3is+s0ql1Cz4ud11hWm0mnsmfNqPWEimDbHSAy9I5OpRKGZS8Z0NMb+jJoDH
         +5QgvBotZ+iT36VxnIQvQsVNBhrPJiD3Y7QJlNWkp2nZT8HoYSMELAopG+9VdOrMi+C3
         zqMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        fh=+1Z/WNYv6ZTeFN0WQdylppopLCD/DPFzOUoH8vyFKC8=;
        b=NGGHkFAjImya7D7QkdrFvyydg4PWu7TPHWl8Toc+RJTOmtvqNPNCsvEU+5C1SLEBRU
         J6rz5+uKLaWXBefdtIfli7+QQ8tbHYj72cAdfJGk0ruNH4qt04umDSnXpmWHg/OoPXim
         FlkVrzAAG6r56/OhLonN3UVzScA8tu6uZlbWAMzP6S9QL6l4fGgNo0tlye3wTb09uS10
         cmx3iGtLSs6ujwd6ymOrJExjdAot0LbiuX9sVJdvqVx8wTkEBCuWw4I9UQh/KChkpeco
         8rOHFz1vPhMIonjLVi16i1mvs3KqzLdKAzUEJaJ6hyepMtF2Wr8oGO/7RTOIBDWyR8Gh
         P+UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490835; x=1797095635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        b=L1JdCXUoaVvzVvSxoF8Log7F+hNv/17oP2cJ8kMVdd0Df8kcyBue6Bn5T0PLAU/U5E
         5g7muhkGz729rbm1yimyhFFM2mRMq1EM31ShHuzhPzGUbtOG7SizZvjPor9+J/I8uj7Y
         WZJIATVLNRmMG0sIpKTeyIPTPgrOXfbwc+LJ1Yk2U7SGyF06032haa83T/Xc8ncbdnyF
         o4MkjyVlkpxKPjpGa7UEdWw8GGf9MrNecGMpFeLXg4RK5R2jT6c1SD0OLvzbIJ4wWx38
         HA/WDmhfmXZawCnI960Zy3jo//h5Qs9EZsD95AuOcm1vuEqCkCtUliCdhZ/pa7r3ioz0
         Xk6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490835; x=1797095635;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEL1B/QLP36U+bdb3FkzjotubtwJRp8mMZ++50pZ7Bg=;
        b=z0Vm64Ps2jhj8rz6pd+bXCLAvv0TtpMn7UFI7GZHWauZ+uxhD9mJ9w9Kurk93+uqMn
         fKX+BRLWBWic/NdyHVz+MiHkUdu9npsIu7O1x25bEd8CIZcTBT8xTjFoXjO2fRnGso1U
         D/8zj+WboHilYJt7FErS3skfImSvBl+m9xYAa/fO2TZpVQsGjLGBX+vi1qGznBXk9uN4
         KVL4qttpi8nQNeDSfKBxmvdKRLJk7LMoOWk4ZP1Qy+DFJgjsSUWo1dRHxCT47kVQTFql
         21IllxS3FFkBM87dPrtdJCcMpedxUfcvkdq7zKfwpITFyPmJZakcCWowI7TodvvkYsfW
         /Iog==
X-Gm-Message-State: AB4q+uFllMJOlZpenQmd+5Pf6Cf6BcO/igQgK3Eosp0CDtR9OXDOFGS0
	azxZOCViDcZVi7+zuWxLDaSfnZzfWoz1CzJtsQpTmJcFigpK+GtWY2218c1D33zI4OHbTwrRXR/
	Vid5TSp5IewS1nSDSrBz/qExFhwyEPXIz+lbYI2ZGDQ==
X-Gm-Gg: AZFdTZd0wSuN4k7xcsTSKeatG3aL54yAKUFbhTVS+W2HJXfyNOcItjXZMT+Pm7n5E+6
	Qis8aSca9YLIBmo5EAAZ4yAWmbgJwNoP1tkJu5eZvGqHtjmqxot6yNIb1eCLY1ugHgrJ4LURwCR
	PcyX+41D/vs7Va0pwTI8r8uDlC70Lcih+MW3wsBlXG2aVox9D7SE5GdpLMs1QmBH6pduEkc4YIf
	NNGbK3606gVEznff7drrr4/jiNetHxS3uYrxW36JsmzTmoq8VWddcFklw0R8AZ3vJ1kENMtnS1W
	KboAXqm/G5ZLIah+p44WT4tQNAqOrnU8rVicAlKAdLmmo3vYA78eAqUCPHi1Da2Hh77FNVLAqVT
	IuRjoBqIfsIFSmNWYq27I4KpdLWmFjvjc+jAg77y1TJPLE/eMN1GsEICSH/pd7uCctPiIgDFFrR
	zMSM/Aroj5xcDMb2C1Ka/CEI9D3uU+jAWiiS//eZK7cKMAplt98YTMzFiQ8i3uSSYwZJ9WqCa5s
	IWo43kd0xKg83b//MlbrKGTaNN37rV4QbDfhgvDqiXrNguw+g0=
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6000:24c9:b0:4bf:2f54:8389 with SMTP id
 ffacd0b85a97d-4d1e8dbcdf6mr13504786f8f.9.1796490835383; Sat, 05 Dec 2026
 09:13:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 12:13:54 -0500
From: yealux <azaalijani06@gmail.com>
Date: Sat, 5 Dec 2026 12:13:54 -0500
X-Gm-Features: Aa3M54q9yLVOrgRqrx4vE8O8R7YH_BYzxf55JK5sj_v2m-43Cmron-e8Wev5ZLI
Message-ID: <CAMr8Ngr05M4bD_PbgLRYBNAkS2VAK8uYv7J3VBXj+BEdyS99fw@mail.gmail.com>
Subject: [PATCH] net/sched: em_meta: reject out-of-range INT shift values
To: jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

The meta ematch stores the shift values from the userspace-supplied
header without any validation. When a packet is classified,
meta_int_apply_extras() shifts an unsigned long by that value, so a
shift of 64 or more is undefined behaviour and triggers a UBSAN
shift-out-of-bounds splat.

Reject such configurations in em_meta_change(): if either value is
of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
the invalid filter is never created. Reproduced with the syzbot C
reproducer: UBSAN splat before this change, clean run after.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: yealux <azaalijani06@gmail.com>
---
 net/sched/em_meta.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df..608b78c9a 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
*data, int len,
 	memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
 	memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));

+	if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+	    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+	     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+		goto errout;
+
 	if (!meta_is_supported(&meta->lvalue) ||
 	    !meta_is_supported(&meta->rvalue)) {
 		err = -EOPNOTSUPP;
-- 
2.56.0
