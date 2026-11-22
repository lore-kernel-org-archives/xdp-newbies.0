Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795377538;
	b=aN3tRQP3OOKTr+/zuOacBG9+YoLlywzJfFY499Uc/wEkBv5Y1kGwzNLUPN4wEGgOgPcZ
	 yf/Edbdo+s9MlhfjuOZlW7Synxpyt55j7S6SO1WNAYU9MDQ4Cnk+DIveaoleLgWvPJKJm
	 VSrLDzqDnQ5AEn4yhccAig/rDkuGAnz70h67L7SjJqEni+RUIkbqqGi3kE0e94F6NXLcn
	 fK0pFMDYlmwl9atCPCLrd4OKH6r/ftVLft565Llpx9t6q83Ebm3g9mLpqWuPZnflZYUqJ
	 YdPKkHMbdVVXs0mJVaB5RwTm1NIcbPV+eB/a+sCE5YgqaIkkebm17eIOJag/YvvYEaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795377538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=TR4UWvQiBxJ5q2ZScLSboxRnlCRgcwdseWJo+NJ8ws4=;
	b=SaMcVpB/nWbNgMEbmbwNl0tNMAnhLwjPHUai60sx0b7pcJcEpSLX//adYR6RyX8jTwFS
	 KXwZqgzP25RFN+XCLymDUNhfvYCOySjbPr1eQJCmxP1MgmQ/mrFNeAAhQRIOg0qFhkFV7
	 qKVyGGFk4rpaCr/5/fctXHd+Q6ial92cdmsX9ngSNCZd9UXFtbQq5DpPmXRxKnkAj4nLb
	 jZT3BmOyrb9T82GHPKVz1x4JEiItXR1dy/L4cVAlNJkPKkkJmnzNjVeOPJ+ik128m33c1
	 cVtvCq5hi9zjfK6nSkhfPNIE7fGjLafKVJRkh89IDp8lmnWesxh6s2d7XZT3DNnTg7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7CY7Wn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC97606A31A
	for <xdp-newbies@vger.kernel.org>; Sun, 22 Nov 2026 19:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wp7CY7Wn
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5126505cb3so333471966b.0
        for <xdp-newbies@vger.kernel.org>; Sun, 22 Nov 2026 11:58:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795377536; cv=none;
        d=google.com; s=arc-20260327;
        b=CTEUCk5WPpAwUgVU4XRYUZvTYtbnAl6ABnwDD1HWJrLVse2n3KE++NeFBiUcl//o++
         LhEdYq0byBwF5gjUfEgCRQg9rTQOD3rOZv0m+8ezP79ZK7NZKgDqvYEgwnO25wQRw/3+
         VxlJ6N85TN+GoVWV71ab+NeLTlKyQtkuDVBsBEwJiqGRrNrFzuR0ySgvSvMEcRJk903/
         XJHiWu+1JemIkJk4lME2u/YZIlFFjnIqVVvSvuXl4NwQq/wKBCCrIk4LOG3bYBCzuVzS
         NyiChtnsBF/PniymBIr5ytQSVyhfmdha7+33x6cvH/tyURrs+bch13tDukIeCdohBpTx
         wmJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:reply-to:mime-version
         :dkim-signature;
        bh=TR4UWvQiBxJ5q2ZScLSboxRnlCRgcwdseWJo+NJ8ws4=;
        fh=TgbYq5UfoE+cqa8MtroVnPnEXUEdTl+LI2AU+LrumBQ=;
        b=bQqsgUpbR0hsqCYg6dK0MWdnzPyHluTqSBltsi1hekRPgMX84zCuhxStMv3m4bZLoD
         aB+lh66kkMhJxP8AFsUjhimzWLeBbllbw2t3dR1OC0zSHeJos5RD0XFv98gVfBo7/w2O
         Ad+GNZS1CGaPwZLDiB12E4oAGLJkegxzzwT2tWMUO6TebobaMqThbpUpImf7y5xP4cQP
         MlcAGhuqz9bPEvKpcblFFHfBcEjoVCL1wShWBcXxLRi0oM4Wtd3j5g1S+6Z8s7choDk0
         kWtpeGn1gxooT3SqRZvfV/0607tEaoOxOHAkj41rsMLp0G/00RNjPVM8P25jM1Edkhft
         Oc+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795377536; x=1795982336; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TR4UWvQiBxJ5q2ZScLSboxRnlCRgcwdseWJo+NJ8ws4=;
        b=Wp7CY7WnBNjChYL1+rKtvRWmvwxuvFBKvXhY3ZJ85RqfIc6ErvlcADnNaxHJjfhUxy
         wiZ5ZTz5uDKSRUixVHAojUjRYtWXE3IFwF5l1eRpqEMJjxEAfw/hW4mWY79kG46wiynZ
         DoCi4gX58I8Vz37Aiu848yRwEjfis8mQxjXgSyhTLMZkNDuB+ohWcdk4ayQ/FHIeo+Oa
         oAqOAkRBf3aPucAnKamqIx83A69nmdv9Gcj+Xg+b/nZZD7k86Bb1FIDiURIJtIZr7pD6
         GzlzX0HABfbJivpsdFzkeVOPdV36Xf2RJaRPJ/l7rLLuL1xGqX2RL6WDL/prmvL8YKRk
         bA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795377536; x=1795982336;
        h=content-type:to:subject:message-id:date:from:reply-to:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TR4UWvQiBxJ5q2ZScLSboxRnlCRgcwdseWJo+NJ8ws4=;
        b=QRMu9y3Bn5lyoAs40SY32vzK9hMd07l0COpZI6cxkgJyk6UMqKqNCNoNXLU9ogv1dh
         jPPCiraNboXsoBoeXCJbLnaE6eFw3utKOghgcUfposqjzIZ++AhGd3N/i/ziw4DYeMU4
         hN1D5WPGunpWDGPGYrC8YEoRtpjrPNGYd9spHXajsqWtWuhOc6MjPUPaRwTdVFW5KNnB
         hRoME+l3eaG8jHTvkNTzu8hsWBFUhyPCZYoQjCbrrorFflix9CXZkFxyyLYD2T9H42+c
         Tq+AKrM6uF29l6ZlW458CstQT8NjS8h3QU60bvP8jXMnCs9gKP8m2czhbRLjytBjMOPs
         I0WA==
X-Gm-Message-State: APuU4Z+cw+3e52wayxSSosG9EcUCFIbjH4V9RwiWNW4L/3DY0uqTvOk+
	6shsSdSHm6n4UkfZwE9+95PtlEtB+RoUoHrxM5p5PjO9cNy5CsNRn7et80LrOeiod3674HJMSad
	JF8xbZqNY1IXaUBo35zLBHgPJuc8ASkI2qBQ7obM=
X-Gm-Gg: AZFdTZfjWmA51AfwztK4NMtGR1tdzs3Fitn29ZDeuPGuCkAiIdovNrRcKNSjxBPXdH9
	+qBL0LDC9Sv540EoY2QQUBeydtFqKK7pQjcbW2klOlUO4u1t81gLoW45hSKKvfWr+MJ0sfuMQhj
	TmEOqAkTlQf5jJ8zrNz39mFAX2OeLwB8qqsbcvhRaVxmDzESJiMjhfCJUIIrt3ZCO/rwKNSOze9
	ZoRqBCiRtEQg14RGEv4PmNg3mKoqWbFaiLozkMjwZnhvOGeUvvNX/sdoGedy/mXvXOe37qz6NEu
	temhpQ77usx+c1ejvTN7Cxlx0NQ4kmD52lRQ9SpEvekRcZHHzQCh57rJ2fP4cXdGHZLwrP9m3HO
	4D0L/LOsAK1ED8hRl5zacfBcYszQQS4MXhHgqnGM=
X-Received: by 2002:a17:906:1304:b0:c4d:212a:192a with SMTP id
 a640c23a62f3a-c513acaff9fmr582187166b.48.1795377536066; Sun, 22 Nov 2026
 11:58:56 -0800 (PST)
X-Mailing-List: xdp-newbies@vger.kernel.org
List-Id: <xdp-newbies.vger.kernel.org>
List-Post: <mailto:xdp-newbies@vger.kernel.org>
List-Help: <mailto:xdp-newbies+help@vger.kernel.org>
List-Subscribe: <mailto:xdp-newbies+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:xdp-newbies+unsubscribe@vger.kernel.org>
List-Owner: <mailto:xdp-newbies+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: allfoxwy@gmail.com
From: allfox wy <allfoxwy@gmail.com>
Date: Mon, 23 Nov 2026 03:58:44 +0800
X-Gm-Features: Aa3M54p2i7EJQEY11tNSpWDS-BxSVzVibar8e2pqDRYV-mKS0bKBu8Gkh948ZP0
Message-ID: <CAPH4NY3Pj7Sh1uQVyb=k9j1SJYgRk6Fn0zx1hZm8QekVG0MNqQ@mail.gmail.com>
Subject: Is there any better reading/solution to the eBPF verifier?
To: xdp-newbies@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Greetings. I'm a newbie learning eBPF. I started my trip from XDP.

I spent 2 days trying to print the last byte of an IP packet. However
it seems to be an difficult problem:
- The last byte of IP packet might not be the (xdp_md*)->data_end,
because Ethernet frame might have padding.
- I don't know if (xdp_md*)->data_end would include Ethernet FCS
checksum or not.

So I tried to find out the offset from IP header itself. That would
resulting in a variable calculated from (struct iphdr*)->tot_len

Then the verifier reject the program saying it can not be sure my
memory access to the last IP byte would land inside valid area.

I tried:
int xdp_print_last_ip_byte(struct xdp_md *ctx)
{
    void *data_end = (void *)(long)ctx->data_end;
    void *data = (void *)(long)ctx->data;

    struct ethhdr *eth = data;
    if ((void *)(eth + 1) > data_end)
        return XDP_PASS;

    if (eth->h_proto != bpf_htons(ETH_P_IP))
        return XDP_PASS;

    struct iphdr *iph = (void *)(eth + 1);
    if ((void *)(iph + 1) > data_end)
        return XDP_PASS;

    __u32 tot_len = bpf_ntohs(iph->tot_len);
    if (tot_len < sizeof(*iph) || tot_len > 1500)
        return XDP_PASS;

    __u8 *last_byte = (__u8 *)iph + tot_len - 1;
    if ((void *)last_byte >= data_end)
        return XDP_PASS;

    bpf_printk("last IP byte: 0x%02x (%u)\n", *last_byte, *last_byte);

    return XDP_PASS;
}

Verification failed: Memory Safety: Access outside bounds

Reason:
  The verifier cannot prove offset + access_size <= object_size. Here,
the minimal bound for a
  memory access is 13 and is outside of the object of size 0. R1 is
pkt; offset is variable: known
  bits 0x0, unknown mask 0xffffffffffffffff; signed range [13, 65548],
unsigned range [13, 65548];
  access_size is 1; object_size is 0.

At:
  xdp_print_last_ip_byte @ my-code.c:34:5
  Source context:
      32 | ...
      33 | ...
  >>> 34 |     bpf_printk("last IP byte: 0x%02x (%u)\n", *last_byte,
*last_byte);
         |     ^-- error: access may be outside object bounds
      35 | ...
      36 | ...


At last, I went to AI.
Surprisingly, AI fixed the verifier problem by:
    ...
    __u32 tot_len = bpf_ntohs(iph->tot_len);
    tot_len &= 0x0fff;
    if (tot_len < sizeof(*iph) || tot_len > 1500)
        return XDP_PASS;
    ...

AI explains that the verifier would loss its bit mask precision during
bpf_ntohs(), so it would verify over a wrong range.

While this seems working, I feel this magic line of bit masking is so
frustrating.

Is there any better / cleaner way to print the last byte of an IP
packet? Could anyone share some link / reading  about how to work with
eBPF verifier or some common programming pattern to deal with it ?

Thank you for patience.
