Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512523;
	b=dXwtY9hTZdVd8+PDOhSM48NOu9UfWa8Wnvd0djJSpD+l+QZEMon/7PZB1qJ1ewi6QKf0
	 JHCE8T+0gLN7bcdVmN8KCmiXZY+t8GMj170bP74WwnLv9ZGkCBl9BzKOgB8J2hJ1OQLjA
	 dcHmpPxTyibZlLQ70z9R0icucRR77KDwBlRLhwNqR4uqzU6LPFIZRjG0ZMbmdqM744k3E
	 VDDdbAuJ5zyE1AlUJbiK7txSh4WDInZJrZvJoF0S6gm/omk02Zz2MKNHI5j75F6jVTwgb
	 tvG5mzsfwB7O4+zRqv77em7yCnLhgTMgGCLJPwzHoXH/J4geIExjX1ofgZs+fJoh6GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nk9fNezPaeUUduMopzhLEoiZ/KUU9Et2pbcPZEI8Ht8=;
	b=wjC6z/h4PgoLSMveRNqEVGMzmHVEYyti8wXKp4iQ0WSWecXMz6xRo+zEPz196rE86o/I
	 DKn6HAqNWJrGSq4VjPmfoHWAsIYAXmwnBQ/jCVPxfEnkwTydjdj+MqVl9LiUP+THGPIC7
	 DLLdg2OeTQ3UE8LViRIzvuQzm77GZZ+z1hkLZA+OjcbgPSAbC/bHO6oguqJVGEO6uS9lg
	 Zgbu18QO4NmjpQGClqeo0Y8YOslltxNw1bhXqfDtUsnmfrHpMNSdVPJwrx2eS5Kzp+1Ja
	 ohYizs0GQXNOcfyGcqIoRVFknKl+V50raXnxl4DcjBJDa1k1FGr5hqWScKsNTz9ztmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uejCs90+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35621606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35621606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=uejCs90+
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f0bb67c65eso584845b3a.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512522; cv=none;
        d=google.com; s=arc-20260327;
        b=THvv+pyF6GsfRGlvfQ/Dsbrk6gYCV9kXl4Q7aqQmkTv0ghLX1s9mX68pZLVz0Ql/Un
         06AOrYvAWVN2wOMfSUZc+DMuR2JjxrK36Nvls5OGo6Ew81pgqxUCWxiWN/Z4prhdYy5E
         jOMAKauAtPo7sS7W2rd9YBz4Ayrw9w3UsZsuL9ljcGMU6tcfExzZXI1xO239DiF947DV
         aRYHMNVIPLKqMqE/8vml3xLiMeo6YjexnBwm7Rl6QhRqx2+STa9R4/shiq2AepBNbayn
         dJ3pPgtR1EoYhPo7c6wwA/MIx3ioBKVDnEIqppxoQLaBnkd5jNUCmHNOagO6ZCt8CamD
         ejrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nk9fNezPaeUUduMopzhLEoiZ/KUU9Et2pbcPZEI8Ht8=;
        fh=LdY33fGiy0FjHxoAC2xN/HyF3JFfXL2mxknct2IJtG4=;
        b=dsL+VJIOUqjWk85MxxqGYZxmF6pZbV2dqyZw3sOESn0yrzWPmtLuQUrLknW6yuvktY
         2M/O4202icux4I+h/jALIeY1xHrI4GJCNcO78Y05wzqJLffydc5wD79b2H2T/i9WDzvl
         gC+/t+wBC6oo6Xwy8G4xcCDHg4NL3TEGLnMmlOqkcIX3qHijUFNueGL3qhpoQxyI1ylE
         Z7vqwHy0NgXW3hfTq4QWnZu3yP+w6RKvYhPf2WgcJ+dnyOsu/0OBSB7d8zf2Gi0JCbIl
         bqw00Tzj9M0fkmbPddqjnRun1XoXWoPBPtvUvATSPifJOF30PPEcD29FSE1ES7TxPCQb
         G9zA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797512522; x=1798117322; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nk9fNezPaeUUduMopzhLEoiZ/KUU9Et2pbcPZEI8Ht8=;
        b=uejCs90+0t+G55D+Psp/hNY1jfoO0scQOaVwjO/5JerBOt72eYYx1OzWgLi6P5THm7
         slDJadb4r0wrlIUX4CZZzxfsMZwS/J5LlDwjxkP/ICT3OggYoflXyfSbg7W6Qe4LTmBs
         2rBdSOxD+bvAC+fnX1lCpU14+hCojn1hpi2R4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512522; x=1798117322;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nk9fNezPaeUUduMopzhLEoiZ/KUU9Et2pbcPZEI8Ht8=;
        b=cNIqbj4DPggYfcD1nwcHoVFOurPHUccUaHbecYv1m//7xayNj/MaDiuJdJ/RCI3Bm5
         tktfbdnp+duzjaanF5PoWQSS/5QKSp6cQ8JUdInRwdTBwWvTwm4IX1wSrMLkXsf092L1
         L/7pLbwGhaM+wdUQrCM6K67bqm5cB4YfrVRD3uSJzDtVLZvQ6yXeNXodU4OFHutBt26u
         G8ag57jbOFuFmHKGuHWVu0tPqVpjp+iUcb7ceozLIINVO5JhqalgsMv+xm0gnEZIFIOg
         i9u+9u4p6GWfiUCLJIjLDzQBUN8pxxh300DknUyVJT+PgHy1Aoj0RF42sccIxC7jRD8U
         9FWQ==
X-Forwarded-Encrypted: i=1; AL+hErG/XSSNPazki5jpqfaBcnk4tc1wz/XGvk8AsWAyDYBtXMhU5K1OmUrFhLIvPWkV27VZSpqtqtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw66V3FlWxg54L5QOkMQlphCiHsX0TaqG1ofzbpU5NffYyvzPP
	s1iT6Y3E14ZhWnT2p0ngfP5DrFR/8aU4uOp+ZS5l/DoiiRjSWqra6WWxndgktSnnbcKhKKsTnW8
	wVjTSuoKDH3ePsQFg6jfYt+2lFS4gBID2jLTHO3+O
X-Gm-Gg: AZFdTZfZKf9Q/CBSzZGHpb7POxVdlgvbDMan53Pliamt84AL5oWjY49gcp1WTAcFdqI
	bIt+yGk0WrvSU+lm7N39fLHMTI/RTDVH24XpmBX4Rm9e6gvay220Aqz8Ew0zxehJFyXYxehcoly
	wlzbyLAjXo0GuRhz6inxfUIjnsSoIHMheZGRHFLjd4w+F7bzN5ZQOPxh07R9DJ1M+NNPgmDWIWW
	Y7Fmf2RKn5qUgdDbKxiqifl2s2wTJiURYbxixIJYxuuK7GWXKSWqa0yeFQN0JnlAXwcz30c9RLE
	63TcBhXsL8B9xfFlLbeUhQtrSH+B8ec7UtpvQ6Nf/+GM0A54b06yC60/lmFRNdkWZKpzgircLNu
	uV+E5ssRshetgIhZGaJlSTN5x3f/a2QK1+zZ98avv+ghGX1kGUL9LxPNYhdaR721FNrbhl4jDrT
	pRYhlflb5CgOBL0nv5YH8lLtMgfCsGTuabrrJ7zbJqmddnC8ZWkchU9SJhtUG3TCCpWU91mySoT
	JLZ5m2oxx6C1Q0sAgfJYcF0wnn8
X-Received: by 2002:a05:6a00:1746:b0:8e2:80ca:5333 with SMTP id
 d2e1a72fcca58-8f2127a3ccfmr1381398b3a.31.1797512522403; Thu, 17 Dec 2026
 05:02:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216082959.90885-1-z2ad0nam@gmail.com> <CAM0EoMkso6=+3b_Eg3A9pFuyOaipvfhXMB8FrGvK+tgAYq6ecg@mail.gmail.com>
 <CAM0EoMmQwFL=JgGUYOfYmRm9JtVSuBkajhvhpD_6yUej4H=VLA@mail.gmail.com> <CAJ3pJaXcCf1H66_3LzVCYXNWndERwhKjEZDzY+O+UK6pWGrSzg@mail.gmail.com>
In-Reply-To: <CAJ3pJaXcCf1H66_3LzVCYXNWndERwhKjEZDzY+O+UK6pWGrSzg@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Thu, 17 Dec 2026 08:01:50 -0500
X-Gm-Features: Aa3M54qltqfyn83QLO1eppA3OHsn2XIpqCrfCDXebEen6A-dyiLzbwimQtzG0D0
Message-ID: <CAM0EoMk56vKWNOSDHGC9hnmbEwpiBHDRS8u28tWCF7G5uUVeRA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Paul Blakey <paulb@mellanox.com>, 
	Yossi Kuperman <yossiku@mellanox.com>, Ilya Maximets <i.maximets@ovn.org>, 
	Zero Day Initiative <zdi-disclosures@trendmicro.com>, Aaron Conole <aconole@redhat.com>, 
	Eelco Chaudron <echaudro@redhat.com>
Content-Type: multipart/mixed; boundary="00000000000060d2780662d3ffd9"

--00000000000060d2780662d3ffd9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sanghyun,

On Thu, Dec 17, 2026 at 6:32=E2=80=AFAM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> On Wed, Dec 16, 2026 at 4:33 AM Jamal Hadi Salim <jhs@mojatatu.com> wrote=
:
> > This issue was reported earlier by zdi-disclosures@trendmicro.com -
> > can you work with them to get a proper fix.
>
> Hi Jamal,
>
> Thanks, I wasn't aware of the earlier report. I'll leave the fix to that =
thread. If my reproducer would help, I'm happy to send it privately.
>

zdi is an exception - even in this AI age they still love to post
under some smoke screen to the security mailing list. IOW, you couldnt
have seen it.
I am attaching two patches that I have tested; they appear ok. Feel
free to conduct proper testing and fix them if needed and send the
patches (I dont need credit).
The OVS one is based on Ilya's analysis.
 Be prepared to resend multiple times because sashiko will find issues
- if you are unable to deal with that let me know and i can take it.

cheers,
jamal

> Thanks,
> Sanghyun

--00000000000060d2780662d3ffd9
Content-Type: application/octet-stream; 
	name="act_ct-recompute-network-offset-after-defr.patchlet"
Content-Disposition: attachment; 
	filename="act_ct-recompute-network-offset-after-defr.patchlet"
Content-Transfer-Encoding: base64
Content-ID: <f_mxrkinja0>
X-Attachment-Id: f_mxrkinja0

LS0tCiBuZXQvc2NoZWQvYWN0X2N0LmMgfCAxNCArKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5n
ZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9uZXQvc2NoZWQvYWN0X2N0LmMgYi9u
ZXQvc2NoZWQvYWN0X2N0LmMKaW5kZXggNzYwMjczM2Q3ZjZiLi5jZDlmZjcyMzRlNmQgMTAwNjQ0
Ci0tLSBhL25ldC9zY2hlZC9hY3RfY3QuYworKysgYi9uZXQvc2NoZWQvYWN0X2N0LmMKQEAgLTk5
MCw2ICs5OTAsNyBAQCBUQ19JTkRJUkVDVF9TQ09QRSBpbnQgdGNmX2N0X2FjdChzdHJ1Y3Qgc2tf
YnVmZiAqc2tiLCBjb25zdCBzdHJ1Y3QgdGNfYWN0aW9uICphLAogCWJvb2wgc2tpcF9hZGQgPSBm
YWxzZTsKIAlib29sIGRlZnJhZyA9IGZhbHNlOwogCXN0cnVjdCBuZl9jb25uICpjdDsKKwlib29s
IGluZ3Jlc3M7CiAJdTggZmFtaWx5OwogCiAJcCA9IHJjdV9kZXJlZmVyZW5jZV9iaChjLT5wYXJh
bXMpOwpAQCAtMTAyMyw2ICsxMDI0LDEyIEBAIFRDX0lORElSRUNUX1NDT1BFIGludCB0Y2ZfY3Rf
YWN0KHN0cnVjdCBza19idWZmICpza2IsIGNvbnN0IHN0cnVjdCB0Y19hY3Rpb24gKmEsCiAJICov
CiAJbmhfb2ZzID0gc2tiX25ldHdvcmtfb2Zmc2V0KHNrYik7CiAJc2tiX3B1bGxfcmNzdW0oc2ti
LCBuaF9vZnMpOworCS8qIFJlYXNzZW1ibHkgbW9ycGhzIHRoZSBza2IgaW50byB0aGUgZmlyc3Qg
ZnJhZ21lbnQncyBnZW9tZXRyeSBhbmQKKwkgKiBjb3BpZXMgaXRzIGZsYWdzLCBzbyByZW1lbWJl
ciB0aGUgZGlyZWN0aW9uIGJlZm9yZSBkZWZyYWcuIE9uCisJICogZWdyZXNzIHRoZSBwdXNoLWJh
Y2sgb2Zmc2V0IGlzIHRoZSBmaXJzdCBmcmFnbWVudCdzIEwyIGxlbmd0aDsKKwkgKiBpbmdyZXNz
IHB1bGxlZCB6ZXJvIGFuZCBrZWVwcyB0aGUgTDMgZGF0YSBwb2ludGVyLgorCSAqLworCWluZ3Jl
c3MgPSBza2JfYXRfdGNfaW5ncmVzcyhza2IpOwogCWVyciA9IHRjZl9jdF9oYW5kbGVfZnJhZ21l
bnRzKG5ldCwgc2tiLCBmYW1pbHksIHAtPnpvbmUsICZkZWZyYWcsCiAJCQkJICAgICAgJnNrYl9p
c19vdXJzKTsKIAlpZiAoZXJyKSB7CkBAIC0xMDM2LDYgKzEwNDMsMTMgQEAgVENfSU5ESVJFQ1Rf
U0NPUEUgaW50IHRjZl9jdF9hY3Qoc3RydWN0IHNrX2J1ZmYgKnNrYiwgY29uc3Qgc3RydWN0IHRj
X2FjdGlvbiAqYSwKIAkJZ290byBvdXRfZnJhZzsKIAl9CiAKKwlpZiAoZGVmcmFnICYmICFpbmdy
ZXNzKSB7CisJCWlmIChza2JfbWFjX2hlYWRlcl93YXNfc2V0KHNrYikpCisJCQluaF9vZnMgPSBz
a2ItPmRhdGEgLSBza2JfbWFjX2hlYWRlcihza2IpOworCQllbHNlCisJCQluaF9vZnMgPSAwOwor
CX0KKwogCWVyciA9IG5mX2N0X3NrYl9uZXR3b3JrX3RyaW0oc2tiLCBmYW1pbHkpOwogCWlmIChl
cnIpCiAJCWdvdG8gZHJvcDsKLS0gCjIuNDMuMAoK
--00000000000060d2780662d3ffd9
Content-Type: application/octet-stream; 
	name="openvswitch-conntrack-fix-skb-geometry-after-def.patchlet"
Content-Disposition: attachment; 
	filename="openvswitch-conntrack-fix-skb-geometry-after-def.patchlet"
Content-Transfer-Encoding: base64
Content-ID: <f_mxrkjbxx1>
X-Attachment-Id: f_mxrkjbxx1

IG5ldC9vcGVudnN3aXRjaC9jb25udHJhY2suYyB8IDExICsrKysrKysrKysrCiBuZXQvb3BlbnZz
d2l0Y2gvZHJvcC5oICAgICAgfCAgMSArCiAyIGZpbGVzIGNoYW5nZWQsIDEyIGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9uZXQvb3BlbnZzd2l0Y2gvY29ubnRyYWNrLmMgYi9uZXQvb3BlbnZz
d2l0Y2gvY29ubnRyYWNrLmMKaW5kZXggZDMzMjZlZGNhYmY3Li5hYjI1ZTQwNDlhYTcgMTAwNjQ0
Ci0tLSBhL25ldC9vcGVudnN3aXRjaC9jb25udHJhY2suYworKysgYi9uZXQvb3BlbnZzd2l0Y2gv
Y29ubnRyYWNrLmMKQEAgLTEwNzYsNiArMTA3NiwxNyBAQCBpbnQgb3ZzX2N0X2V4ZWN1dGUoc3Ry
dWN0IG5ldCAqbmV0LCBzdHJ1Y3Qgc2tfYnVmZiAqc2tiLAogCQkJCQkgICAgICBpbmZvLT5mYW1p
bHksIHNrYik7CiAJCWlmIChlcnIpCiAJCQlyZXR1cm4gZXJyOworCisJCS8qIFJlYXNzZW1ibHkg
dG9vayB0aGUgZmlyc3QgZnJhZ21lbnQncyBnZW9tZXRyeTsgdGhlIGNhY2hlZAorCQkgKiBvZmZz
ZXQgYW5kIHRoZSBrZXkncyBMMiBwcm90b2NvbCBtYXkgbm8gbG9uZ2VyIG1hdGNoLgorCQkgKi8K
KwkJbmhfb2ZzID0gc2tiLT5kYXRhIC0gc2tiX21hY19oZWFkZXIoc2tiKTsKKwkJaWYgKCEhbmhf
b2ZzICE9CisJCSAgICAob3ZzX2tleV9tYWNfcHJvdG8oa2V5KSA9PSBNQUNfUFJPVE9fRVRIRVJO
RVQpKSB7CisJCQlvdnNfa2ZyZWVfc2tiX3JlYXNvbihza2IsCisJCQkJCSAgICAgT1ZTX0RST1Bf
RlJBR19NQUNfUFJPVE9fTUlTTUFUQ0gpOworCQkJcmV0dXJuIC1FSU5WQUw7CisJCX0KIAl9CiAK
IAlpZiAoaW5mby0+Y29tbWl0KQpkaWZmIC0tZ2l0IGEvbmV0L29wZW52c3dpdGNoL2Ryb3AuaCBi
L25ldC9vcGVudnN3aXRjaC9kcm9wLmgKaW5kZXggY2VkZjliN2I1Nzk2Li5iM2NlYWNlODE3ZTkg
MTAwNjQ0Ci0tLSBhL25ldC9vcGVudnN3aXRjaC9kcm9wLmgKKysrIGIvbmV0L29wZW52c3dpdGNo
L2Ryb3AuaApAQCAtMjAsNiArMjAsNyBAQAogCVIoT1ZTX0RST1BfRlJBR19JTlZBTElEX1BST1RP
KQkJXAogCVIoT1ZTX0RST1BfQ09OTlRSQUNLKQkJCVwKIAlSKE9WU19EUk9QX0lQX1RUTCkJCQlc
CisJUihPVlNfRFJPUF9GUkFHX01BQ19QUk9UT19NSVNNQVRDSCkJXAogCS8qIGRlbGliZXJhdGUg
Y29tbWVudCBmb3IgdHJhaWxpbmcgXCAqLwogCiBlbnVtIG92c19kcm9wX3JlYXNvbiB7Ci0tIAoy
LjQzLjAKCg==
--00000000000060d2780662d3ffd9--
