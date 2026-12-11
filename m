Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992513;
	b=5gFQOVyhQrnQrS9LPFDgQap5BbC77AKiZKYNmWJ43/bxEa4cs9DnFxaSHUCgX+zxYy1T
	 OL1x4unHeK2wAOE2YJThHeAP2LW6IcLoiSu6u9ro7nEa4yhy4OiDrCXTFVt/w5OiWqLe8
	 Iq5uIBCg0x9FoBGLAtnrbksyspdHYQJnrulPowpKOzO+3ZtK0t1vYn4aDwr/cPcTzzQIj
	 lAbwTRDqBwEZTG/ZE5KSK0WvO0qwjek8SWnQmoi+GLuaEWLCl/IKpkYjSRqKrCk5z04hd
	 wxWioMDw0WU36KW/QammWhSOWhWXOYToOxK/tqFFfwzBaMnr/xf9fQxFILCLBQ9uyMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
	b=Cz/JinjDMr2yqsuvaJwu3mEEk3doQczCaaV54MzDbuSl07atgSVjzalGX0v+VSLibv3B
	 F05edk/gtce2EmAs+ozKzJWqKX3bld8D5cg3zUIQrw4Lgi/z1Kb6AfcUu1JAPNGTO7kUm
	 CX6BlE2pmleFDi1JGyHoE977Nn9x9n6fOOdbgWK8uE3u6IlSS6X1uoXJlWAWUbv/094uJ
	 fx+X6bd7OAeDAmXkYYcKglYO3dReligJvu6eHboHqHtLbDIs2QzrtEE0bdLawRYzcaf0A
	 l4NFN8PURB4R9JwZrV1ESV09f+aG/ys4kltDKye3dE/m9Vg28e5DzrvilI6pJgdxStA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B4lkSUk4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01BE606A338
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01BE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B4lkSUk4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso555742f8f.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992511; x=1797597311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
        b=B4lkSUk4inMgfNHrnizyJPPFBvICJqjl6Q4wi2xMc7K5rfpKqFGnUJS4m/W7D36PRH
         PD6vbTvIAS5Ai/so27tvov/1JDDPIoUleR4WU29OqIw8qni/GoZyskEseMPEmtWFcnRN
         w+g0YSk25dg+mjgfH8q+VTv0k5cGcCaW6QQfkjFH7JU4WXCFmQS7uZPj9EUNTb3ElhHd
         TTqFtoDiT7iiQ6kS4hQL2jc0FjgfisOdr5CSmVJ65gMgCjFAs0vdlzfdYaV0JqoBv6Jo
         u8+n3nzLMOaENwpxoqJr3cGJlKpt3tm1iMNA9J7YFElHtNguSSY206LlxQylKsf6fDQV
         zXGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992511; x=1797597311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hh35cgB5llKswE3VizO6Qa+EsuTShr+rL3Q+ZzZPGc=;
        b=rT7UqIweXWD7EzDHmvlM9atTsQ36wRszC2p3V2+YEPLW6uTv3qKUX8DJxMF7rWQNbr
         gAfYL0L9VnqsBx5tfT3J4TeGpM9/bscaWjOF+Wr4hURz/Q1PzvKA8m4d4YMEXd86q2L6
         6ZZXNV1mPE9AAbPYwY4yWvQX7HfgNXBa+dEELFR8PuF/BF5Iw8Gnu+KEOn+GLso9oxB9
         8ct4zi82oY9fMMOcip32uvZS7Ys4fWkIs4kxNJMtqo3BXNtEQSReD0VW9DrKzJPqPmCL
         T5QOJLEz6/oq8AlKHR5OsUfkKagmDLBltLD6d2VukFKI+f1CE8SbyzaaMB8g5UgfMgF+
         8/bg==
X-Forwarded-Encrypted: i=1; AL+hErHd8ZyyMCTFoya764VZ3/dwF/9sEaaI8/81NvJNw5ycg59i9aoB8JMQMFfHph7i4fwzY+AU2Wo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aInzmDRCJlJ0RKI9vWFvzbSvi05zEwt1+m47mSkventxIP2Me
	WwJ1RDgr6851RedbnVvrN+lhO07BzXiDX4GjHEcjpj45X7PwoB/QX7yObdQX9SrAU9M=
X-Gm-Gg: AZFdTZf5zTWR8khW5gVYXCXfqlOnDJUrOZ1L9SLAPRUh0c7HYBR2/0BWiz/Fz7SQ/Yh
	rSOIYao+NyxUCY/1YYFvpMOyT97sp9siQ414mJwejZJU1qxiyZr0aTvEKTBAqLWvdlEEKKHWemu
	NwIFNB22VRrT6zim8U9aGo9Agb4hpxuetAPimvIfeWNH8V901wc3fdKgWm5XUODN+0orwvyUVVV
	iG3PjxaiHhdTEoxORWcxgpNK7iYdlaaYlgmkFsNL4BipUh1STSdKBWH9iWQ6F+v77/gBcgGFUfc
	fQDFCtq2UFFZOOyCTaYdJyU5GI0pIRfZazmKP9gq5nschN+0IuMUSnQOSJonDa+FZolyRBGwGmr
	c5W7CsnIOeahh2l/2ahQFNKesEo9Ekp/FvITtmAZTZAFXHjrmZboU5DtGwXCH6Sx0bGTaGK83ek
	BEGGxIF5g0B1434uc2ONYDpGtF1UqVWDOZm4OS3ph2b2gHWzq0SywOJBjWdxD39ZyzVi+rpvIPw
	5dcrMlb6FRCKF+eml2UmytUPCAlo231AP8y7MAlTe0dMsdJNxXc3RvaS0gE6ktGb9vOzV1Vf+pe
	O8fO/1Uto3F2g4bgnGeZqd1aMrfZwJeHV+AXNc4IR2lXyDOckVY=
X-Received: by 2002:a05:600c:c176:b0:4bc:2f03:544 with SMTP id 5b1f17b1804b1-4bc2f0308b0mr17983485e9.2.1796992511283;
        Fri, 11 Dec 2026 04:35:11 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm45223875e9.12.2026.12.11.04.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:10 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 09/15] bpf: factor out per-member mprog query writes
Date: Fri, 11 Dec 2026 14:30:38 +0200
Message-ID: <20261211123044.4037985-10-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

XDP multi reports the same per-member fields as tcx and netkit, but
also reports a legacy program that is not stored in the mprog entry and
marks it with a program flag.

Factor out the per-member copy into bpf_mprog_query_member() and let
the caller pass the program flags to report.

No functional change for tcx and netkit.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 include/linux/bpf_mprog.h |  3 +++
 kernel/bpf/mprog.c        | 55 ++++++++++++++++++++++++---------------
 2 files changed, 37 insertions(+), 21 deletions(-)

diff --git a/include/linux/bpf_mprog.h b/include/linux/bpf_mprog.h
index 4c774c8508ee..a6b45e9da3c5 100644
--- a/include/linux/bpf_mprog.h
+++ b/include/linux/bpf_mprog.h
@@ -351,6 +351,9 @@ int bpf_mprog_detach(struct bpf_mprog_entry *entry,
 		     struct bpf_prog *prog, struct bpf_link *link,
 		     u32 flags, u32 id_or_fd, u64 revision);
 
+int bpf_mprog_query_member(const union bpf_attr *attr, u32 index,
+			   const struct bpf_prog *prog,
+			   const struct bpf_link *link, u32 prog_flags);
 int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		    struct bpf_mprog_entry *entry);
 
diff --git a/kernel/bpf/mprog.c b/kernel/bpf/mprog.c
index b756931a00c8..7838cabc61ff 100644
--- a/kernel/bpf/mprog.c
+++ b/kernel/bpf/mprog.c
@@ -395,18 +395,44 @@ int bpf_mprog_detach(struct bpf_mprog_entry *entry,
 	return ret;
 }
 
-int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
-		    struct bpf_mprog_entry *entry)
+int bpf_mprog_query_member(const union bpf_attr *attr, u32 index,
+			   const struct bpf_prog *prog,
+			   const struct bpf_link *link, u32 prog_flags)
 {
 	u32 __user *uprog_flags, *ulink_flags;
 	u32 __user *uprog_id, *ulink_id;
+	u32 id = prog->aux->id;
+	const u32 flags = 0;
+
+	uprog_id = u64_to_user_ptr(attr->query.prog_ids);
+	uprog_flags = u64_to_user_ptr(attr->query.prog_attach_flags);
+	ulink_id = u64_to_user_ptr(attr->query.link_ids);
+	ulink_flags = u64_to_user_ptr(attr->query.link_attach_flags);
+	if (copy_to_user(uprog_id + index, &id, sizeof(id)))
+		return -EFAULT;
+	if (uprog_flags &&
+	    copy_to_user(uprog_flags + index, &prog_flags, sizeof(prog_flags)))
+		return -EFAULT;
+	id = link ? link->id : 0;
+	if (ulink_id && copy_to_user(ulink_id + index, &id, sizeof(id)))
+		return -EFAULT;
+	if (ulink_flags &&
+	    copy_to_user(ulink_flags + index, &flags, sizeof(flags)))
+		return -EFAULT;
+	return 0;
+}
+
+int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
+		    struct bpf_mprog_entry *entry)
+{
 	struct bpf_mprog_fp *fp;
 	struct bpf_mprog_cp *cp;
 	struct bpf_prog *prog;
 	const u32 flags = 0;
-	u32 id, count = 0;
 	u64 revision = 1;
 	int i, ret = 0;
+	u32 count = 0;
+	int err;
 
 	if (attr->query.query_flags || attr->query.attach_flags)
 		return -EINVAL;
@@ -420,11 +446,8 @@ int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		return -EFAULT;
 	if (copy_to_user(&uattr->query.count, &count, sizeof(count)))
 		return -EFAULT;
-	uprog_id = u64_to_user_ptr(attr->query.prog_ids);
-	uprog_flags = u64_to_user_ptr(attr->query.prog_attach_flags);
-	ulink_id = u64_to_user_ptr(attr->query.link_ids);
-	ulink_flags = u64_to_user_ptr(attr->query.link_attach_flags);
-	if (attr->query.count == 0 || !uprog_id || !count)
+	if (!attr->query.count || !count ||
+	    !u64_to_user_ptr(attr->query.prog_ids))
 		return 0;
 	if (attr->query.count < count) {
 		count = attr->query.count;
@@ -435,19 +458,9 @@ int bpf_mprog_query(const union bpf_attr *attr, union bpf_attr __user *uattr,
 		prog = READ_ONCE(fp->prog);
 		if (!prog)
 			break;
-		id = prog->aux->id;
-		if (copy_to_user(uprog_id + i, &id, sizeof(id)))
-			return -EFAULT;
-		if (uprog_flags &&
-		    copy_to_user(uprog_flags + i, &flags, sizeof(flags)))
-			return -EFAULT;
-		id = cp->link ? cp->link->id : 0;
-		if (ulink_id &&
-		    copy_to_user(ulink_id + i, &id, sizeof(id)))
-			return -EFAULT;
-		if (ulink_flags &&
-		    copy_to_user(ulink_flags + i, &flags, sizeof(flags)))
-			return -EFAULT;
+		err = bpf_mprog_query_member(attr, i, prog, cp->link, 0);
+		if (err)
+			return err;
 		if (i + 1 == count)
 			break;
 	}
-- 
2.47.3

